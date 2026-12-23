; ============================================================================
; Function: sub_FFF14B4E
; Address:  0xFFF14B4E - 0xFFF14BFD (size=175 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF15153 (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF15233 (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF15287 (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF152DB (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF15336 (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF15414 (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF154C0 (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF15581 (sub_FFF14BFD) [Code_Near_Call]
; Strings referenced (3):
;   0xFFF9DDF7: 'ab12'
;   0xFFF9DDF2: 'AB12'
;   0xFFF9DDFC: '123456789'
; ============================================================================

sub_FFF14B4E:
  ; XREF IN: 0xFFF15153(Code_Near_Call), 0xFFF15233(Code_Near_Call), 0xFFF15287(Code_Near_Call), 0xFFF152DB(Code_Near_Call), 0xFFF15336(Code_Near_Call), 0xFFF15414(Code_Near_Call), 0xFFF154C0(Code_Near_Call), 0xFFF15581(Code_Near_Call)
  FFF14B4E  5B15              movu.b  r1, r5
  FFF14B50  EF24              mov.l   r2, r4
  FFF14B52  FB2217B20000      mov.l   #byte_B217, r2  ; XREF OUT: 0x0000B217:byte_B217
  FFF14B58  6105              cmp     #0, r5
  FFF14B5A  2026              beq.b   loc_FFF14B80  ; XREF OUT: 0xFFF14B80:loc_FFF14B80
  FFF14B5C  6115              cmp     #1, r5
  FFF14B5E  3B9E00            bne.w   loc_FFF14BFC  ; XREF OUT: 0xFFF14BFC:loc_FFF14BFC
  FFF14B61  5B41              movu.b  r4, r1
  FFF14B63  6101              cmp     #0, r1
  FFF14B65  2128              bne.b   loc_FFF14B8D  ; XREF OUT: 0xFFF14B8D:loc_FFF14B8D
  FFF14B67  FB4250050000      mov.l   #byte_550, r4  ; XREF OUT: 0x00000550:byte_550
  FFF14B6D  5945A8            movu.b  0A8h[r4], r5
  FFF14B70  6165              cmp     #6, r5
  FFF14B72  210E              bne.b   loc_FFF14B80  ; XREF OUT: 0xFFF14B80:loc_FFF14B80
  FFF14B74  72249600          add     #96h, r2, r4
  FFF14B78  FB32F7DDF9FF      mov.l   #aAb12, r3; "ab12"  ; XREF OUT: 0xFFF9DDF7:aAb12
  FFF14B7E  2E0C              bra.b   loc_FFF14B8A  ; XREF OUT: 0xFFF14B8A:loc_FFF14B8A
loc_FFF14B80:
  ; XREF IN: 0xFFF14B5A(Code_Near_Jump), 0xFFF14B72(Code_Near_Jump)
  FFF14B80  72249600          add     #96h, r2, r4
  FFF14B84  FB32F2DDF9FF      mov.l   #aAb12_0, r3; "AB12"  ; XREF OUT: 0xFFF9DDF2:aAb12_0
loc_FFF14B8A:
  ; XREF IN: 0xFFF14B7E(Code_Near_Jump)
  FFF14B8A  E034              mov.l   [r3], [r4]
  FFF14B8C  02                rts
loc_FFF14B8D:
  ; XREF IN: 0xFFF14B65(Code_Near_Jump)
  FFF14B8D  FB32FCDDF9FF      mov.l   #a123456789, r3; "123456789"  ; XREF OUT: 0xFFF9DDFC:a123456789
  FFF14B93  C4324E            mov.b   [r3], 4Eh[r2]
  FFF14B96  FB32FEDDF9FF      mov.l   #(a123456789+2), r3; "23456789"  ; XREF OUT: 0xFFF9DDFE
  FFF14B9C  C43256            mov.b   [r3], 56h[r2]
  FFF14B9F  FB3200DEF9FF      mov.l   #(a123456789+4), r3; "3456789"  ; XREF OUT: 0xFFF9DE00
  FFF14BA5  C4325E            mov.b   [r3], 5Eh[r2]
  FFF14BA8  FB3202DEF9FF      mov.l   #(a123456789+6), r3; "456789"  ; XREF OUT: 0xFFF9DE02
  FFF14BAE  C43266            mov.b   [r3], 66h[r2]
  FFF14BB1  FB3204DEF9FF      mov.l   #(a123456789+8), r3; "56789"  ; XREF OUT: 0xFFF9DE04
  FFF14BB7  C4326E            mov.b   [r3], 6Eh[r2]
  FFF14BBA  FB3206DEF9FF      mov.l   #(a123456789+0Ah), r3; "6789"  ; XREF OUT: 0xFFF9DE06
  FFF14BC0  C43276            mov.b   [r3], 76h[r2]
  FFF14BC3  FB3208DEF9FF      mov.l   #(a123456789+0Ch), r3; "789"  ; XREF OUT: 0xFFF9DE08
  FFF14BC9  C4327E            mov.b   [r3], 7Eh[r2]
  FFF14BCC  FB320ADEF9FF      mov.l   #(a123456789+0Eh), r3; "89"  ; XREF OUT: 0xFFF9DE0A
  FFF14BD2  C43286            mov.b   [r3], 86h[r2]
  FFF14BD5  FB320CDEF9FF      mov.l   #(a123456789+10h), r3; "9"  ; XREF OUT: 0xFFF9DE0C
  FFF14BDB  C4328E            mov.b   [r3], 8Eh[r2]
  FFF14BDE  FB320EDEF9FF      mov.l   #unk_FFF9DE0E, r3  ; XREF OUT: 0xFFF9DE0E:unk_FFF9DE0E
  FFF14BE4  C4329E            mov.b   [r3], 9Eh[r2]
  FFF14BE7  6111              cmp     #1, r1
  FFF14BE9  1A                bne.s   loc_FFF14BF3  ; XREF OUT: 0xFFF14BF3:loc_FFF14BF3
  FFF14BEA  FB3210DEF9FF      mov.l   #unk_FFF9DE10, r3  ; XREF OUT: 0xFFF9DE10:unk_FFF9DE10
  FFF14BF0  C43296            mov.b   [r3], 96h[r2]
loc_FFF14BF3:
  ; XREF IN: 0xFFF14BE9(Code_Near_Jump)
  FFF14BF3  FB3212DEF9FF      mov.l   #unk_FFF9DE12, r3  ; XREF OUT: 0xFFF9DE12:unk_FFF9DE12
  FFF14BF9  D43253            mov.w   [r3], 0A6h[r2]
loc_FFF14BFC:
  ; XREF IN: 0xFFF14B5E(Code_Near_Jump)
  FFF14BFC  02                rts
