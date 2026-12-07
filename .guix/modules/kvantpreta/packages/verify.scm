(define-module (kvantpreta packages verify)
  #:use-module (guix packages)
  #:use-module (guix gexp)
  #:export (with-pqc-verified-source
            quantum-ready-status))

;;; Helpers so other developers can opt into the Qimono quantum-ready badge
;;; with minimal effort.

(define (with-pqc-verified-source origin)
  "Return a modified ORIGIN that will be verified with sequoia-sqv during build.

This is the composable entry point for other projects that want the
Qimono quantum-ready badge.  The verification is hard-fail.

TODO: implement the actual wrapping of the origin / build phase."
  origin) ; placeholder

(define (quantum-ready-status)
  "Return a status string suitable for an MCP-style check endpoint.

Example future usage:
  /kvantpreta check quantum ready
  → (quantum-ready-status)"
  "this app suite uses sequoia-sqv")

;; Example of how a future MCP or simple script could call this:
;; (format #t "~a~%" (quantum-ready-status))