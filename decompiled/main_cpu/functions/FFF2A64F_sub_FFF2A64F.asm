; ============================================================================
; Function: sub_FFF2A64F
; Address:  0xFFF2A64F - 0xFFF2A690 (size=65 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2A6A4 (sub_FFF2A690) [Code_Near_Call]
;   <- 0xFFF2A6F5 (sub_FFF2A690) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1B3E2 (sub_FFF1B3E2) [Code_Near_Call]
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF1B387 (sub_FFF1B387) [Code_Near_Call]
; ============================================================================

sub_FFF2A64F:
  ; XREF IN: 0xFFF2A6A4(Code_Near_Call), 0xFFF2A6F5(Code_Near_Call)
  FFF2A64F  6E68              pushm   r6-r8
  FFF2A651  EF18              mov.l   r1, r8
  FFF2A653  5B27              movu.b  r2, r7
  FFF2A655  6606              mov.l   #0, r6
  FFF2A657  2E10              bra.b   loc_FFF2A667  ; XREF OUT: 0xFFF2A667:loc_FFF2A667
loc_FFF2A659:
  ; XREF IN: 0xFFF2A66B(Code_Near_Jump)
  FFF2A659  FF2186            add     r8, r6, r1
  FFF2A65C  05860DFF          bsr.a   sub_FFF1B3E2  ; XREF OUT: 0xFFF1B3E2:sub_FFF1B3E2
  FFF2A660  6101              cmp     #0, r1
  FFF2A662  13                beq.s   loc_FFF2A665  ; XREF OUT: 0xFFF2A665:loc_FFF2A665
  FFF2A663  6216              add     #1, r6
loc_FFF2A665:
  ; XREF IN: 0xFFF2A662(Code_Near_Jump)
  FFF2A665  6216              add     #1, r6
loc_FFF2A667:
  ; XREF IN: 0xFFF2A657(Code_Near_Jump)
  FFF2A667  5B66              movu.b  r6, r6
  FFF2A669  4776              cmp     r7, r6
  FFF2A66B  29EE              blt.b   loc_FFF2A659  ; XREF OUT: 0xFFF2A659:loc_FFF2A659
  FFF2A66D  717501            add     #1, r7, r5
  FFF2A670  5B55              movu.b  r5, r5
  FFF2A672  4756              cmp     r5, r6
  FFF2A674  2904              blt.b   loc_FFF2A678  ; XREF OUT: 0xFFF2A678:loc_FFF2A678
  FFF2A676  6017              sub     #1, r7
loc_FFF2A678:
  ; XREF IN: 0xFFF2A674(Code_Near_Jump)
  FFF2A678  05A91700          bsr.a   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF2A67C  EF13              mov.l   r1, r3
  FFF2A67E  EF81              mov.l   r8, r1
  FFF2A680  5B72              movu.b  r7, r2
  FFF2A682  05050DFF          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF2A686  6101              cmp     #0, r1
  FFF2A688  1B                bne.s   loc_FFF2A68B  ; XREF OUT: 0xFFF2A68B:loc_FFF2A68B
  FFF2A689  6607              mov.l   #0, r7
loc_FFF2A68B:
  ; XREF IN: 0xFFF2A688(Code_Near_Jump)
  FFF2A68B  5B71              movu.b  r7, r1
  FFF2A68D  3F6803            rtsd    #0Ch, r6-r8
