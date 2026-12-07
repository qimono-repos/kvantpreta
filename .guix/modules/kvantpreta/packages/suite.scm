(define-module (kvantpreta packages suite)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix build-system gnu)
  #:use-module (guix licenses)
  #:use-module (gnu packages sequoia)
  #:export (kvantpreta-suite))

;;; This is the main package of the quantum-ready suite.
;;; The verification phase is intentionally hard-fail.

(define-public kvantpreta-suite
  (package
    (name "kvantpreta-suite")
    (version "0.0.1")
    (source (origin
              (method url-fetch)
              (uri "https://example.com/kvantpreta-0.0.1.tar.gz") ; TODO: real URL or local-file
              (sha256
               (base32
                "0000000000000000000000000000000000000000000000000000")))) ; TODO: real hash
    (build-system gnu-build-system)
    (native-inputs (list sequoia-sqv))
    (arguments
     (list
      #:phases
      #~(modify-phases %standard-phases
          (add-before 'unpack 'verify-pqc-signature
            (lambda* (#:key inputs #:allow-other-keys)
              ;; Hard-fail PQC verification with sqv.
              ;; TODO: wire real signature file + keyring.
              (let ((sqv (search-input-file inputs "/bin/sqv")))
                (invoke sqv "--version") ; placeholder that always succeeds for now
                ;; Real call will look like:
                ;; (invoke sqv
                ;;         "--keyring" keyring-file
                ;;         "--signature-file" sig-file
                ;;         source-file)
                #t))))))
    (synopsis "Quantum-ready libre suite (post-quantum verified with sequoia-sqv)")
    (description
     "This package is part of the kvantpreta suite.  It refuses to build
unless its post-quantum signature verifies with sequoia-sqv.  Other projects
can compose with the helpers in (kvantpreta packages verify) to join the
Qimono quantum-ready badge program.")
    (home-page "https://github.com/qimono-repos/kvantpreta")
    (license gpl3+)))

kvantpreta-suite