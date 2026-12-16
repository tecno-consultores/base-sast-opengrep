package clean

import (
	"crypto/sha256"
	"crypto/tls"
	"database/sql"
	"os/exec"
)

func SafeConfig() *tls.Config {
	return &tls.Config{MinVersion: tls.VersionTLS13}
}

func SafeQuery(db *sql.DB, id string) (*sql.Rows, error) {
	return db.Query("SELECT id FROM users WHERE id = $1", id)
}

func SafeExec(arg string) ([]byte, error) {
	return exec.Command("echo", arg).Output()
}

func SafeHash(data []byte) [32]byte {
	return sha256.Sum256(data)
}
