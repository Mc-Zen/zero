#import "num.typ": num
#import "state.typ": num-state
#import "units.typ": qty, unit
#import "parsing.typ": nonum, to-normalized-numeral-table

#let is-normal-cell(cell, format, default: none) = {
  (
    (
      format.at(cell.x, default: default) == none or to-normalized-numeral-table(cell.body) == none
    )
      and cell.body.func() != nonum
  )
}

#let reconstruct-zero-cell(
  cell,
  format,
  col-widths: auto,
  default: none,
  state: auto,
) = context {
  if cell.body.func() == nonum {
    return cell.body.body
  }
  let align = (col-widths: col-widths, col: cell.x)

  let (data, prefix, suffix) = to-normalized-numeral-table(cell.body)
  let cell-fmt = format.at(cell.x, default: default)
  let args = if type(cell-fmt) == dictionary {
    cell-fmt
  } else { (:) }

  if type(data) == dictionary {
    if data.at("round", default: none) != none { args.round = data.round }
    args += data.args.named()
    let info = data.at("info", default: data.at("raw", default: none))
    if data.at("unit", default: none) != none {
      if info != none {
        return qty(
          info,
          data.unit,
          state: state,
          align: align,
          prefix: prefix,
          suffix: suffix,
          ..args,
        )
      } else {
        return unit(
          data.unit,
          ..args,
        )
      }
    } else {
      if data.at("info", default: none) == none {
        data
      }
      return num(
        data.at("info", default: data.at("raw", default: none)),
        prefix: prefix,
        suffix: suffix,
        state: state,
        align: align,
        ..args,
      )
    }
  } else {
    return num(
      data,
      prefix: prefix,
      suffix: suffix,
      state: state,
      align: align,
      ..args,
    )
  }
}

#let show-ztable(it, format: none) = {
  if format == none or it.children.len() == 0 { return it }
  assert.eq(
    type(format),
    array,
    message: "The parameter `format` requires an array argument, got " + repr(format),
  )

  let table = context {
    let state = num-state.get()

    let table-end = query(selector(<__pillar-table__>).after(here())).first().location()

    let number-infos = query(
      selector(<__pillar-num__>).after(here()).before(table-end),
    ).map(x => x.value)

    if number-infos.len() == 0 {
      // first layout pass
      return {
        show table.cell: it => {
          if is-normal-cell(it, format) { it } else {
            reconstruct-zero-cell(it, format, state: state)
          }
        }
        it
      }
    }

    // second layout pass
    let aligned-columns = range(format.len()).filter(x => format.at(x) != none)
    let col-widths = (none,) * format.len()
    for col in aligned-columns {
      let filtered-cells = number-infos.filter(x => x.at(0) == col)
      col-widths.at(col) = range(1, 6).map(i => calc.max(
        0pt,
        ..filtered-cells.map(x => x.at(i)),
      ))
    }

    // why does this recursive show rule work?
    // It's because the function is-normal-cell checks whether the cell body is only made up of text nodes.
    // After this show rule runs once, the cell body is contextual and the show rule breaks out of recursion. 
    show table.cell: it => {
      if is-normal-cell(it, format) { it } else {
        table.cell(
          reconstruct-zero-cell(it, format, col-widths: col-widths.at(it.x), state: state),
          align: it.align,
          x: it.x,
          y: it.y,
          inset: it.inset,
        )
      }
    }
    it
  }
  table + [#metadata(none)<__pillar-table__>] + place(hide(std.table()))
}


#let ztable(..children, format: none) = {
  show-ztable(table(..children), format: format)
}

#let format-table(..format) = {
  show-ztable.with(format: format.pos())
}
