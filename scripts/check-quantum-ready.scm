#!/usr/bin/env guile
!#

;;; Minimal check script that can later become an MCP endpoint.
;;; Usage: guile scripts/check-quantum-ready.scm

(use-modules (kvantpreta packages verify))

(format #t "~a~%" (quantum-ready-status))
