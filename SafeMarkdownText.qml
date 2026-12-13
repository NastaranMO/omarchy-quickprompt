import QtQuick
import qs.Commons
import qs.Commons as Commons
import "Markdown.js" as Markdown

// Safe inline Markdown text renderer.
// Every character of `rawText` is HTML-escaped inside Markdown.renderInlineHtml()
// before a strictly whitelisted subset of inline tags (<b>, <i>, <s>, <u>,
// <font>, <br/>) is emitted. Raw HTML and <img> tags can never be interpreted.
TextEdit {
  id: root

  property string rawText: ""
  property color codeColor: Commons.Color.menu.selectedText
  property color accentColor: Commons.Color.menu.selectedText
  property string monoFamily: Style.font.family
  property real lineHeight: 1.45

  readOnly: true
  selectByMouse: true
  textFormat: TextEdit.RichText
  text: "<div style=\"line-height:" + Math.round(lineHeight * 100) + "%;\">"
    + Markdown.renderInlineHtml(rawText, String(codeColor), String(accentColor), monoFamily)
    + "</div>"
  color: Commons.Color.menu.text
  selectionColor: Commons.Color.menu.selectedBackground
  selectedTextColor: Commons.Color.menu.selectedText
  font.family: Style.font.menuFamily
  font.pixelSize: Style.font.subtitle
  wrapMode: TextEdit.Wrap
}
