package embedfile_test

import (
	"os/exec"
	"testing"
)

// TestEmbed runs the host binary built by TinyGo and checks it prints the
// embedded file.
func TestEmbed(t *testing.T) {
	out, err := exec.Command("./embedfile").CombinedOutput()
	if err != nil {
		t.Fatalf("running embedfile: %v\n%s", err, out)
	}
	if got, want := string(out), "embedded hello\n"; got != want {
		t.Errorf("got %q, want %q", got, want)
	}
}
