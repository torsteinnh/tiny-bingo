#import "tiny-bingo.typ": read-words, make-board

#set document(title: "ITK summerparty\nBINGO")
#set page(paper: "a5")
#show title: set align(center)

#let words = read-words("words.txt")

#let pages = 15
#for i in range(pages) {
  title()
  align(center, "Talk with someone who...")
  
  let seed = datetime.today().day() + datetime.today().month() + datetime.today().year() + i
  make-board(words, seed, size: 5, textsize: 8pt)

  [Mark or punch through cells as you talk to people, once you have a full row, column or diagonal, shout "BINGO!" and claim the prize!]
  
  if i != pages - 1 { pagebreak() }
}
