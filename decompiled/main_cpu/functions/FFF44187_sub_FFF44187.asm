; ============================================================================
; Function: sub_FFF44187
; Address:  0xFFF44187 - 0xFFF441E1 (size=90 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF28DC1 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F3E (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF290A3 (sub_FFF28FBC) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF45DD3 (sub_FFF45DD3) [Code_Near_Call]
;   -> 0xFFF45DE1 (sub_FFF45DE1) [Code_Near_Call]
;   -> 0xFFF45FCC (sub_FFF45FCC) [Code_Near_Call]
;   -> 0xFFF454F7 (sub_FFF454F7) [Code_Near_Call]
;   -> 0xFFF454E8 (sub_FFF454E8) [Code_Near_Call]
;   -> 0xFFF43F29 (sub_FFF43F29) [Code_Near_Call]
;   -> 0xFFF6F48C (sub_FFF6F48C) [Code_Near_Call]
;   -> 0xFFF43F86 (sub_FFF43F86) [Code_Near_Call]
;   -> 0xFFF43FC3 (sub_FFF43FC3) [Code_Near_Call]
;   -> 0xFFF4A55E (sub_FFF4A55E) [Code_Near_Jump]
; ============================================================================

sub_FFF44187:
  ; XREF IN: 0xFFF28DC1(Code_Near_Call), 0xFFF28F3E(Code_Near_Call), 0xFFF290A3(Code_Near_Call)
  FFF44187  054C1C00          bsr.a   sub_FFF45DD3  ; XREF OUT: 0xFFF45DD3:sub_FFF45DD3
  FFF4418B  6101              cmp     #0, r1
  FFF4418D  2053              beq.b   loc_FFF441E0  ; XREF OUT: 0xFFF441E0:loc_FFF441E0
  FFF4418F  FB42CC3F0000      mov.l   #byte_3FCC, r4  ; XREF OUT: 0x00003FCC:byte_3FCC
  FFF44195  F849F401          mov.w   #1F4h, [r4]
  FFF44199  05481C00          bsr.a   sub_FFF45DE1  ; XREF OUT: 0xFFF45DE1:sub_FFF45DE1
  FFF4419D  052F1E00          bsr.a   sub_FFF45FCC  ; XREF OUT: 0xFFF45FCC:sub_FFF45FCC
  FFF441A1  6101              cmp     #0, r1
  FFF441A3  213D              bne.b   loc_FFF441E0  ; XREF OUT: 0xFFF441E0:loc_FFF441E0
  FFF441A5  05521300          bsr.a   sub_FFF454F7  ; XREF OUT: 0xFFF454F7:sub_FFF454F7
  FFF441A9  6101              cmp     #0, r1
  FFF441AB  201A              beq.b   loc_FFF441C5  ; XREF OUT: 0xFFF441C5:loc_FFF441C5
  FFF441AD  053B1300          bsr.a   sub_FFF454E8  ; XREF OUT: 0xFFF454E8:sub_FFF454E8
  FFF441B1  6101              cmp     #0, r1
  FFF441B3  212D              bne.b   loc_FFF441E0  ; XREF OUT: 0xFFF441E0:loc_FFF441E0
  FFF441B5  3974FD            bsr.w   sub_FFF43F29  ; XREF OUT: 0xFFF43F29:sub_FFF43F29
  FFF441B8  6101              cmp     #0, r1
  FFF441BA  2126              bne.b   loc_FFF441E0  ; XREF OUT: 0xFFF441E0:loc_FFF441E0
  FFF441BC  05D0B202          bsr.a   sub_FFF6F48C  ; XREF OUT: 0xFFF6F48C:sub_FFF6F48C
  FFF441C0  39C6FD            bsr.w   sub_FFF43F86  ; XREF OUT: 0xFFF43F86:sub_FFF43F86
  FFF441C3  2E17              bra.b   loc_FFF441DA  ; XREF OUT: 0xFFF441DA:loc_FFF441DA
loc_FFF441C5:
  ; XREF IN: 0xFFF441AB(Code_Near_Jump)
  FFF441C5  3964FD            bsr.w   sub_FFF43F29  ; XREF OUT: 0xFFF43F29:sub_FFF43F29
  FFF441C8  6101              cmp     #0, r1
  FFF441CA  2116              bne.b   loc_FFF441E0  ; XREF OUT: 0xFFF441E0:loc_FFF441E0
  FFF441CC  051C1300          bsr.a   sub_FFF454E8  ; XREF OUT: 0xFFF454E8:sub_FFF454E8
  FFF441D0  6101              cmp     #0, r1
  FFF441D2  1D                bne.s   loc_FFF441D7  ; XREF OUT: 0xFFF441D7:loc_FFF441D7
  FFF441D3  05B9B202          bsr.a   sub_FFF6F48C  ; XREF OUT: 0xFFF6F48C:sub_FFF6F48C
loc_FFF441D7:
  ; XREF IN: 0xFFF441D2(Code_Near_Jump)
  FFF441D7  39ECFD            bsr.w   sub_FFF43FC3  ; XREF OUT: 0xFFF43FC3:sub_FFF43FC3
loc_FFF441DA:
  ; XREF IN: 0xFFF441C3(Code_Near_Jump)
  FFF441DA  6601              mov.l   #0, r1
  FFF441DC  04826300          bra.a   sub_FFF4A55E  ; XREF OUT: 0xFFF4A55E:sub_FFF4A55E
loc_FFF441E0:
  ; XREF IN: 0xFFF4418D(Code_Near_Jump), 0xFFF441A3(Code_Near_Jump), 0xFFF441B3(Code_Near_Jump), 0xFFF441BA(Code_Near_Jump), 0xFFF441CA(Code_Near_Jump)
  FFF441E0  02                rts
