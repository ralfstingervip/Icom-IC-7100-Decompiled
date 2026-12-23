; ============================================================================
; Function: sub_FFF30F6A
; Address:  0xFFF30F6A - 0xFFF30F76 (size=12 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF31157 (sub_FFF31101) [Code_Near_Call]
;   <- 0xFFF31320 (sub_FFF312EB) [Code_Near_Call]
; ============================================================================

sub_FFF30F6A:
  ; XREF IN: 0xFFF31157(Code_Near_Call), 0xFFF31320(Code_Near_Call)
  FFF30F6A  FB2267B10000      mov.l   #byte_B167, r2  ; XREF OUT: 0x0000B167:byte_B167
  FFF30F70  754310            mov.l   #10h, r3
  FFF30F73  7F8F              smovf
  FFF30F75  02                rts
