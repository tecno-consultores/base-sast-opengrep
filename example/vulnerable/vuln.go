package vuln

import "crypto/tls"

func UnsafeTLS() *tls.Config {
	return &tls.Config{InsecureSkipVerify: true}
}
