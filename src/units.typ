#import "num.typ": num, process-input
#import "state.typ": num-state, update-num-state
#import "assertions.typ": assert-settable-args
#import "parsing.typ": compute-eng-digits, parse-numeral
#import "accessibility.typ": extract-prefix-and-unit, generate-unit-alt-description
#import "utility.typ"

/// [internal function]
/// Parse a text-based unit specification.
/// - Consecutive units can be separated by a space.
///   (Why is this necessary? in "kg m" the "kg" needs to be close
///    but distinguishable from the "m")
/// - Exponents are allowed as in "m^2"
/// - A unit in the fraction can be specified either with a negative
///   exponent "s^-1" or by adding a slash before "/s"
/// - Prefixes are allowed and should be prepended to the
/// constituent unit without
///   a space in between. Example: `"/mm^2"`. Occurrences of "mu" will be replaced
///   by the greek mu symbol.
/// Returns: a dictionary with the keys "numerator" and "denominator",
/// both containing a list where each entry is a tuple with the unit symbol
/// as the first element and the exponent as the second element. The exponent
/// is always positive.
#let parse-unit-str(str) = {
  str += " "
  str = str.replace("mu", "µ")

  let numerator = ()
  let denominator = ()
  let unit = ""
  let per = false

  let get-symbol-and-exponent(str, per) = {
    let pow-index = str.position("^")
    if pow-index == none { return (str, "1") }

    let exponent = str.slice(pow-index + 1)
    assert(
      exponent.len() > 0,
      message: "Invalid unit: missing exponent after \"^\"",
    )
    exponent = exponent.trim("(").trim(")")
    let symbol = str.slice(0, pow-index)
    assert(
      symbol.len() != 0,
      message: "Invalid unit: an exponent needs to be preceded by a unit",
    )
    return (symbol, exponent)
  }

  for c in str {
    if c in "/ " {
      // both "/" and " " terminate the current unit
      if unit.len() == 0 {
        if c == "/" { per = true }
        continue
      }

      let (symbol, exponent) = get-symbol-and-exponent(unit, per)
      if symbol.starts-with("u") {
        symbol = "µ" + symbol.slice(1)
      }
      if exponent.starts-with("-") {
        per = not per
        exponent = exponent.slice(1)
      }
      // exponent = [#exponent]
      if unit != "1" {
        // make calls like "1/s" possible in addition to "/s"
        if per { denominator.push((symbol, exponent)) } else {
          numerator.push((symbol, exponent))
        }
      }
      per = false
      unit = ""

      if c == "/" { per = true }
    } else {
      unit += c
    }
  }

  (numerator: numerator, denominator: denominator)
}

#let parse-unit(..children) = {
  children = children.pos()
  if children.len() == 1 and type(children.first()) == str {
    return parse-unit-str(children.first())
  }

  let numerator = ()
  let denominator = ()

  for child in children {
    if type(child) in (str, content, symbol) {
      numerator.push((child, "1"))
    } else if type(child) == array {
      assert(
        child.len() == 2,
        message: "Unit entries need to be a tuple of a unit and an exponent, got " + repr(child),
      )
      let (unit, exponent) = child
      assert(
        type(exponent) in (int, float, str),
        message: "The exponent of a unit entry needs to be an int, float, or str, got " + repr(exponent),
      )
      if type(exponent) in (int, float) {
        exponent = str(exponent).replace("−", "-")
      }
      if exponent.starts-with("-") {
        exponent = exponent.slice(1)
        denominator.push((unit, exponent))
      } else {
        numerator.push((unit, exponent))
      }
    } else {
      assert(
        false,
        message: "Expected str, content, symbol or a unit-exponent pair, got " + repr(child),
      )
    }
  }

  (numerator: numerator, denominator: denominator)
}




#let prefix-exponents = (
  "a": -18, "f": -15, "p": -12, "n": -9, "µ": -6, "m": -3, "c": -2, "d": -1,
  "da": 1, "h": 2, "k": 3, "M": 6, "G": 9, "T": 12, "P": 15, "E": 18,
)
#let eng-prefixes = (
  "-18": "a", "-15": "f", "-12": "p", "-9": "n", "-6": "µ", "-3": "m", "0": "",
  "3": "k", "6": "M", "9": "G", "12": "T", "15": "P", "18": "E",
)
#let unprefixable-units = (
  "%", "‰", "°", "′", "″", "min", "h", "d", "au", "ha", "dB",
)
#let split-unit-prefix(unit) = {
  if type(unit) not in (str, symbol) { return ("", unit) }
  let name = str(unit)
  // The SI base unit of mass already carries a prefix.
  if name == "kg" { return ("k", "g") }

  let parts = extract-prefix-and-unit(name)
  if parts == none { return ("", name) }
  let (prefix, base) = parts
  if base in unprefixable-units { return none }
  if prefix == none or base == "kg" { return ("", name) }
  // Slice the original string to keep e.g. a lowercase liter. Both variants of
  // mu have the same length.
  (prefix, name.slice(prefix.len()))
}
#let apply-eng-prefix(info, unit, unit-exponent) = {
  let parts = split-unit-prefix(unit)
  if parts == none { return none }
  let (prefix, base) = parts
  let prefix-exponent = prefix-exponents.at(prefix, default: 0)

  let exponent = compute-eng-digits(
    info,
    unit-exponent: unit-exponent,
    prefix-exponent: prefix-exponent,
    clamp-to-valid-prefixes: true,
  )
  let new-prefix-exponent = prefix-exponent + int(exponent / unit-exponent)
  let new-prefix = eng-prefixes.at(str(new-prefix-exponent).replace("−", "-"))
  (unit: new-prefix + base, exponent: exponent)
}


#let liter-impl = context {
  if not num-state.get().unit.lowercase-liter {
    "L"
  } else {
    "l"
  }
}

#let format-unit-power(unit, exponent, math: true, negative: false) = {
  if type(exponent) in (int, float) {
    exponent = str(exponent)
  }

  exponent = [#exponent]
  if negative {
    exponent = sym.minus + exponent
  }

  if type(unit) == str and unit.ends-with("L") {
    unit = unit.replace("L", "") + liter-impl
  }

  if exponent in (1, [1], "1") {
    unit
  } else {
    if math {
      std.math.attach(unit, t: exponent)
    } else {
      unit + super(typographic: false, exponent)
    }
  }
}

#let fold-units(
  ..units,
  exp-multiplier,
  math: true,
  unit-separator: sym.space.nobreak.narrow,
  use-sqrt: true,
  /// Which units to cancel. This should be none or an array of pairs
  /// `(index: int, count: auto | int)` where index specifies the index
  /// of a unit component and count specifies how many instances of the 
  /// component to cancel, e.g., we can cancel up to three instances of
  /// m^3 (when the exponent is 3). When the count is auto, the entire
  /// unit component is canceled.
  /// -> none | array
  cancel: none
) = {
  units = units.pos()

  let cancel-function = if math { std.math.cancel } else { strike }
  let indices-to-cancel-completely = ()

  if cancel != none {
    for (i, count) in cancel {
      assert(
        i >= 0 and i < units.len(),
        message: "Index to cancel out of bounds."
      )
      let (unit, exponent) = units.at(i)
      let exponent-value = int(exponent)
      if count == auto or count == exponent-value {
        indices-to-cancel-completely.push(i)
      } else {
        assert(
          count <= exponent-value,
          message: "Cannot cancel "+str(count) + " instances of unit component "+repr(unit)+"^"+str(exponent-value)
        )
        let new-exponent = exponent-value - count
        if new-exponent == 1 {
          new-exponent = none
        }
        exponent = [#cancel-function(exponent)#new-exponent]
        units.at(i) = (unit, exponent)
      }
    }
  }

  let units = units
    .map(((unit, exponent)) => {
      if use-sqrt and exponent == "0.5" and exp-multiplier == 1 and math {
        return std.math.sqrt(unit)
      }
      format-unit-power(
        unit,
        exponent,
        math: math,
        negative: exp-multiplier == -1,
      )
    })

  
  for i in indices-to-cancel-completely {
    units.at(i) = cancel-function(units.at(i))
  }
  
  let folded-units = units.join(unit-separator)
  if math {
    std.math.upright(folded-units)
  } else {
    folded-units
  }
}

/// Show a unit that has been parsed with @parse-unit-str.
#let show-unit(
  /// The unit elements in the numerator.
  /// -> array
  numerator,

  /// The unit elements in the denominator.
  /// -> array
  denominator,

  /// Mode for displaying fractions.
  /// -> "power" | "fraction" | "inline"
  fraction: "power",

  /// Whether to use an equation or plain text elements.
  math: true,

  /// Symbol to use between constituent units.
  /// -> content
  unit-separator: sym.space.nobreak.narrow,

  /// Whether to display a square root symbol when the exponent is 1/2.
  use-sqrt: true,

  /// The alt description for the unit.
  /// -> auto | str
  alt: auto,

  /// Value of the mantissa, if part of quantity
  /// -> float
  value: 1,

  /// Indices of unit components to to display canceled out, counting first 
  /// in the numerator and then in the denominator.
  /// -> none | array
  cancel: none,

  /// Unprocessed arguments.
  ..args,
) = {
  assert(
    fraction in ("power", "fraction", "inline"),
    message: "Invalid fraction: " + fraction + ". Expected \"power\", \"fraction\", or \"inline\"",
  )
  if alt == auto {
    alt = generate-unit-alt-description(numerator, denominator, value: value)
  }

  let equation = std.math.equation.with(alt: alt)

  let fold-units = fold-units.with(
    unit-separator: unit-separator + sym.wj,
    math: math,
    use-sqrt: use-sqrt,
  )

  let cancel-numerator = none
  let cancel-denominator = none
  if cancel != none {
    cancel = cancel.map(instruction => {
      if type(instruction) == int { (instruction, auto) }
      else { instruction }
    })
    cancel-numerator = cancel.filter(i => i.first() < numerator.len())
    cancel-denominator = cancel
      .filter(i => i.first() >= numerator.len())
      .map(i => (i.at(0) - numerator.len(), i.at(1)))
  }
  
  let numerator-content = fold-units(..numerator, 1, cancel: cancel-numerator)
  if denominator.len() == 0 {
    return if math { equation($#numerator-content$) } else { numerator-content }
  }

  let denom-exp-multiplier = if fraction == "power" { -1 } else { 1 }
  let denominator-content = fold-units(
    ..denominator, 
    denom-exp-multiplier, 
    cancel: cancel-denominator
  )

  if fraction == "power" {
    // Numerator could be empty!
    let result = denominator-content
    if numerator.len() != 0 {
      result = numerator-content + unit-separator + sym.wj + result
    }
    return if math { equation($result$) } else { result }
  }

  // For the two fractional modes, the numerator shall not be empty.
  if numerator.len() == 0 { numerator-content = $1$ }

  if math {
    if denominator.len() > 1 and fraction == "inline" {
      denominator-content = $(#denominator-content)$
    }
    set std.math.frac(style: "horizontal") if fraction == "inline"
    equation($#numerator-content/#denominator-content$)
  } else {
    if denominator.len() > 1 {
      denominator-content = [(#denominator-content)]
    }
    numerator-content + "/" + denominator-content
  }
}


#let unit(
  unit,
  alt: auto,
  cancel: none,
  ..args,
) = {
  utility.create-unit-metadata(unit, alt: alt, ..args)
  context {
    let args = (unit: args.named())
    if "math" in args.unit {
      args.math = args.unit.math
    }
    let num-state = update-num-state(num-state.get(), args)

    let result = (
      show-unit(
        unit.numerator,
        unit.denominator,
        ..num-state.unit,
        math: num-state.math,
        alt: alt,
        cancel: cancel
      )
    )
    result
  }
}




#let qty(
  value,
  unit,
  alt: auto,
  cancel: none,
  ..args,
) = {
  let info = process-input(value)
  utility.create-qty-metadata(info, value, unit, alt: alt, ..args)
  context {
    let unit = unit

    let num-state = update-num-state(
      num-state.get(),
      (unit: args.named()) + args.named(),
    )

    let separator = sym.space.thin
    if num-state.math {
      separator = math.equation($separator$, alt: sym.zws)
    }

    let angles = ("°", "′", "″", sym.degree, sym.prime, sym.prime.double)
    if unit.numerator.len() > 0 and unit.numerator.at(0).at(0) in angles {
      separator = none
    }

    let (int-digits, frac-digits) = (info.int, info.frac)

    let is-zero = (info.int + info.frac).trim("0") == ""
    if num-state.unit.prefix == auto and num-state.exponent == "eng" and unit.numerator.len() > 0 and not is-zero {
      let (first-unit, first-unit-exponent) = unit.numerator.first()
      if first-unit-exponent != "0.5" and not "." in first-unit-exponent {
        let eng = apply-eng-prefix(info, first-unit, int(first-unit-exponent))
        if eng != none {
          num-state.prefixed-eng = eng.exponent
          unit.numerator.first().first() = eng.unit

          // this fixes unit singular/plural in accessibility.
          let e = if info.e == none { 0 } else { int(info.e) }
          (int-digits, frac-digits) = utility.shift-decimal-left(
            int-digits, frac-digits, digits: eng.exponent - e
          )
          if num-state.trim-zeros {
            frac-digits = frac-digits.trim("0", at: end)
          }
        }
      }
    }
    let breakable = utility.process-breakable(num-state.breakable)

    let result = {
      num(value, state: num-state, force-parentheses-around-uncertainty: true)
      sym.wj
      separator
      if not breakable.unit { sym.wj }
      show-unit(
        unit.numerator,
        unit.denominator,
        fraction: num-state.unit.fraction,
        unit-separator: num-state.unit.unit-separator,
        math: num-state.math,
        use-sqrt: num-state.unit.use-sqrt,
        alt: alt,
        // Very large integers don't fit into an int.
        value: if frac-digits == "" and int-digits.len() < 19 {
          int(int-digits)
        } else {
          float(int-digits + "." + frac-digits)
        },
        cancel: cancel
      )
    }

    result
  }
}


#let set-unit(..args) = {
  num-state.update(s => {
    assert-settable-args(args, s.unit, name: "set-unit")
    s.unit += args.named()
    s
  })
}
