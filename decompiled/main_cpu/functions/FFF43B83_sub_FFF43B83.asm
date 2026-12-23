; ============================================================================
; Function: sub_FFF43B83
; Address:  0xFFF43B83 - 0xFFF43BA1 (size=30 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4ED96 (sub_FFF4ED2A) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF4E033 (sub_FFF4E033) [Code_Near_Call]
;   -> 0xFFF4E06B (sub_FFF4E06B) [Code_Near_Call]
;   -> 0xFFF4E0A5 (sub_FFF4E0A5) [Code_Near_Jump]
; ============================================================================

sub_FFF43B83:
  ; XREF IN: 0xFFF4ED96(Code_Near_Jump)
  FFF43B83  FB1296DB0000      mov.l   #byte_DB96, r1  ; XREF OUT: 0x0000DB96:byte_DB96
  FFF43B89  05AAA400          bsr.a   sub_FFF4E033  ; XREF OUT: 0xFFF4E033:sub_FFF4E033
  FFF43B8D  FB128EDB0000      mov.l   #byte_DB8E, r1  ; XREF OUT: 0x0000DB8E:byte_DB8E
  FFF43B93  05D8A400          bsr.a   sub_FFF4E06B  ; XREF OUT: 0xFFF4E06B:sub_FFF4E06B
  FFF43B97  FB1286DB0000      mov.l   #byte_DB86, r1  ; XREF OUT: 0x0000DB86:byte_DB86
  FFF43B9D  0408A500          bra.a   sub_FFF4E0A5  ; XREF OUT: 0xFFF4E0A5:sub_FFF4E0A5
