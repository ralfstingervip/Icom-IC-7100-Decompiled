; ============================================================================
; Function: sub_FFF10760
; Address:  0xFFF10760 - 0xFFF1078A (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F872 (sub_FFF0F85A) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF22685 (sub_FFF22685) [Code_Near_Call]
; ============================================================================

sub_FFF10760:
  ; XREF IN: 0xFFF0F872(Code_Near_Call)
  FFF10760  7EA6              push.l  r6
  FFF10762  FB5203D60000      mov.l   #byte_D603, r5  ; XREF OUT: 0x0000D603:byte_D603
  FFF10768  F5570B            btst    #7, 0Bh[r5].b
  FFF1076B  FCDB52            scgeu.l r5
  FFF1076E  715600            add     #0, r5, r6
  FFF10771  2014              beq.b   loc_FFF10785  ; XREF OUT: 0xFFF10785:loc_FFF10785
  FFF10773  6671              mov.l   #7, r1
  FFF10775  394106            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF10778  394106            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF1077B  397306            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF1077E  6101              cmp     #0, r1
  FFF10780  15                beq.s   loc_FFF10785  ; XREF OUT: 0xFFF10785:loc_FFF10785
  FFF10781  05041F01          bsr.a   sub_FFF22685  ; XREF OUT: 0xFFF22685:sub_FFF22685
loc_FFF10785:
  ; XREF IN: 0xFFF10771(Code_Near_Jump), 0xFFF10780(Code_Near_Jump)
  FFF10785  EF61              mov.l   r6, r1
  FFF10787  3F6601            rtsd    #4, r6-r6
