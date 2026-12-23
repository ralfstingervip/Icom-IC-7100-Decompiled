; ============================================================================
; Function: sub_FFF2C291
; Address:  0xFFF2C291 - 0xFFF2C2CD (size=99 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF1FB25 (sub_FFF1FB1D) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF2C1F5 (sub_FFF2C1F5) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF2C291..0xFFF2C2CD ---
sub_FFF2C291:
  ; XREF IN: 0xFFF1FB25(Code_Near_Call)
  FFF2C291  FB4222340000      mov.l   #byte_3422, r4  ; XREF OUT: 0x00003422:byte_3422
  FFF2C297  5C45              movu.w  [r4], r5
  FFF2C299  5B11              movu.b  r1, r1
  FFF2C29B  4B15              add     r1, r5
  FFF2C29D  FB421E340000      mov.l   #byte_341E, r4  ; XREF OUT: 0x0000341E:byte_341E
  FFF2C2A3  5F53              movu.w  r5, r3
  FFF2C2A5  5C45              movu.w  [r4], r5
  FFF2C2A7  755591            cmp     #-6Fh, r5
  FFF2C2AA  2117              bne.b   loc_FFF2C2C1  ; XREF OUT: 0xFFF2C2C1:loc_FFF2C2C1
  FFF2C2AC  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF2C2B2  595495            movu.b  95h[r5], r4
  FFF2C2B5  5B35              movu.b  r3, r5
  FFF2C2B7  4754              cmp     r5, r4
  FFF2C2B9  2011              beq.b   loc_FFF2C2CA  ; XREF OUT: 0xFFF2C2CA:loc_FFF2C2CA
  FFF2C2BB  EF31              mov.l   r3, r1
  FFF2C2BD  3938FF            bsr.w   sub_FFF2C1F5  ; XREF OUT: 0xFFF2C1F5:sub_FFF2C1F5
  FFF2C2C0  0A                bra.s   loc_FFF2C2CA  ; XREF OUT: 0xFFF2C2CA:loc_FFF2C2CA
loc_FFF2C2C1:
  ; XREF IN: 0xFFF2C2AA(Code_Near_Jump)
  FFF2C2C1  EF31              mov.l   r3, r1
  FFF2C2C3  3932FF            bsr.w   sub_FFF2C1F5  ; XREF OUT: 0xFFF2C1F5:sub_FFF2C1F5
  FFF2C2C6  04A9FC00          bra.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF2C2CA:
  ; XREF IN: 0xFFF2C2B9(Code_Near_Jump), 0xFFF2C2C0(Code_Near_Jump)
  FFF2C2CA  38A505            bra.w   loc_FFF2C86F  ; XREF OUT: 0xFFF2C86F:loc_FFF2C86F
; --- Chunk 0xFFF2C86F..0xFFF2C896 ---
loc_FFF2C86F:
  ; XREF IN: 0xFFF2C2CA(Code_Near_Jump)
  FFF2C86F  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF2C875  594595            movu.b  95h[r4], r5
  FFF2C878  6105              cmp     #0, r5
  FFF2C87A  200C              beq.b   loc_FFF2C886  ; XREF OUT: 0xFFF2C886:loc_FFF2C886
  FFF2C87C  6115              cmp     #1, r5
  FFF2C87E  200C              beq.b   loc_FFF2C88A  ; XREF OUT: 0xFFF2C88A:loc_FFF2C88A
  FFF2C880  6125              cmp     #2, r5
  FFF2C882  200C              beq.b   loc_FFF2C88E  ; XREF OUT: 0xFFF2C88E:loc_FFF2C88E
  FFF2C884  2E11              bra.b   loc_FFF2C895  ; XREF OUT: 0xFFF2C895:loc_FFF2C895
loc_FFF2C886:
  ; XREF IN: 0xFFF2C87A(Code_Near_Jump)
  FFF2C886  04E9F600          bra.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF2C88A:
  ; XREF IN: 0xFFF2C87E(Code_Near_Jump)
  FFF2C88A  75415D            mov.l   #5Dh, r1 ; ']'
  FFF2C88D  0C                bra.s   loc_FFF2C891  ; XREF OUT: 0xFFF2C891:loc_FFF2C891
loc_FFF2C88E:
  ; XREF IN: 0xFFF2C882(Code_Near_Jump)
  FFF2C88E  75415E            mov.l   #5Eh, r1 ; '^'
loc_FFF2C891:
  ; XREF IN: 0xFFF2C88D(Code_Near_Jump)
  FFF2C891  045CF800          bra.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF2C895:
  ; XREF IN: 0xFFF2C884(Code_Near_Jump)
  FFF2C895  02                rts
