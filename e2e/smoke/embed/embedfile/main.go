// Command embedfile checks that //go:embed works when TinyGo builds from a
// go_path tree whose files are sandbox symlinks.
package main

import _ "embed"

//go:embed message.txt
var message string

func main() {
	print(message)
}
