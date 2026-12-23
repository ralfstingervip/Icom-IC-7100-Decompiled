; ============================================================================
; Function: sub_FFF43F71
; Address:  0xFFF43F71 - 0xFFF43F86 (size=68 bytes, chunks=2)
; Callers (3):
;   <- 0xFFF28DBD (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F3A (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF2909F (sub_FFF28FBC) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF454E8 (sub_FFF454E8) [Code_Near_Call]
;   -> 0xFFF454F7 (sub_FFF454F7) [Code_Near_Call]
;   -> 0xFFF45491 (sub_FFF45491) [Code_Near_Call]
;   -> 0xFFF45DBC (sub_FFF45DBC) [Code_Near_Call]
;   -> 0xFFF45DCA (sub_FFF45DCA) [Code_Near_Call]
;   -> 0xFFF43F29 (sub_FFF43F29) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF43F71..0xFFF43F86 ---
sub_FFF43F71:
  ; XREF IN: 0xFFF28DBD(Code_Near_Call), 0xFFF28F3A(Code_Near_Call), 0xFFF2909F(Code_Near_Call)
  FFF43F71  054B1E00          bsr.a   sub_FFF45DBC  ; XREF OUT: 0xFFF45DBC:sub_FFF45DBC
  FFF43F75  6101              cmp     #0, r1
  FFF43F77  200E              beq.b   loc_FFF43F85  ; XREF OUT: 0xFFF43F85:loc_FFF43F85
  FFF43F79  05511E00          bsr.a   sub_FFF45DCA  ; XREF OUT: 0xFFF45DCA:sub_FFF45DCA
  FFF43F7D  39ACFF            bsr.w   sub_FFF43F29  ; XREF OUT: 0xFFF43F29:sub_FFF43F29
  FFF43F80  6101              cmp     #0, r1
  FFF43F82  1B                bne.s   loc_FFF43F85  ; XREF OUT: 0xFFF43F85:loc_FFF43F85
  FFF43F83  2EBF              bra.b   loc_FFF43F42  ; XREF OUT: 0xFFF43F42:loc_FFF43F42
loc_FFF43F85:
  ; XREF IN: 0xFFF43F77(Code_Near_Jump), 0xFFF43F82(Code_Near_Jump)
  FFF43F85  02                rts
; --- Chunk 0xFFF43F42..0xFFF43F71 ---
loc_FFF43F42:
  ; XREF IN: 0xFFF43F83(Code_Near_Jump)
  FFF43F42  05A61500          bsr.a   sub_FFF454E8  ; XREF OUT: 0xFFF454E8:sub_FFF454E8
  FFF43F46  6101              cmp     #0, r1
  FFF43F48  2128              bne.b   loc_FFF43F70  ; XREF OUT: 0xFFF43F70:loc_FFF43F70
  FFF43F4A  05AD1500          bsr.a   sub_FFF454F7  ; XREF OUT: 0xFFF454F7:sub_FFF454F7
  FFF43F4E  6101              cmp     #0, r1
  FFF43F50  2117              bne.b   loc_FFF43F67  ; XREF OUT: 0xFFF43F67:loc_FFF43F67
  FFF43F52  FB5283DB0000      mov.l   #byte_DB83, r5  ; XREF OUT: 0x0000DB83:byte_DB83
  FFF43F58  F057              bset    #7, [r5].b
  FFF43F5A  05371500          bsr.a   sub_FFF45491  ; XREF OUT: 0xFFF45491:sub_FFF45491
  FFF43F5E  FB42E4E90000      mov.l   #byte_E9E4, r4  ; XREF OUT: 0x0000E9E4:byte_E9E4
  FFF43F64  C341              mov.b   r1, [r4]
  FFF43F66  02                rts
loc_FFF43F67:
  ; XREF IN: 0xFFF43F50(Code_Near_Jump)
  FFF43F67  FB42E4E90000      mov.l   #byte_E9E4, r4  ; XREF OUT: 0x0000E9E4:byte_E9E4
  FFF43F6D  F84400            mov.b   #0, [r4]
loc_FFF43F70:
  ; XREF IN: 0xFFF43F48(Code_Near_Jump)
  FFF43F70  02                rts
