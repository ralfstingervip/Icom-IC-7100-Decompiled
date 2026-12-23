; ============================================================================
; Function: sub_FFF1D620
; Address:  0xFFF1D620 - 0xFFF1D658 (size=56 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1B656 (sub_FFF1B612) [Code_Near_Call]
;   <- 0xFFF1B908 (sub_FFF1B771) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF1D620:
  ; XREF IN: 0xFFF1B656(Code_Near_Call), 0xFFF1B908(Code_Near_Call)
  FFF1D620  7EA6              push.l  r6
  FFF1D622  7100F0            add     #-10h, sp, sp
  FFF1D625  6606              mov.l   #0, r6
  FFF1D627  7361F0FB01        add     #1FBF0h, r6, r1
  FFF1D62C  EF02              mov.l   sp, r2
  FFF1D62E  4361              sub     r6, r1
  FFF1D630  754310            mov.l   #10h, r3
  FFF1D633  057B9FFF          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF1D637  EF02              mov.l   sp, r2
  FFF1D639  FB12BFB4F9FF      mov.l   #(aPartialvfoRst+7), r1; "VFO Rst"  ; XREF OUT: 0xFFF9B4BF
  FFF1D63F  6673              mov.l   #7, r3
  FFF1D641  05BADF05          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF1D645  6101              cmp     #0, r1
  FFF1D647  2806              bge.b   loc_FFF1D64D  ; XREF OUT: 0xFFF1D64D:loc_FFF1D64D
  FFF1D649  FB66FF            mov.l   #-1, r6
  FFF1D64C  0F                bra.s   loc_FFF1D653  ; XREF OUT: 0xFFF1D653:loc_FFF1D653
loc_FFF1D64D:
  ; XREF IN: 0xFFF1D647(Code_Near_Jump)
  FFF1D64D  6101              cmp     #0, r1
  FFF1D64F  2B04              ble.b   loc_FFF1D653  ; XREF OUT: 0xFFF1D653:loc_FFF1D653
  FFF1D651  6616              mov.l   #1, r6
loc_FFF1D653:
  ; XREF IN: 0xFFF1D64C(Code_Near_Jump), 0xFFF1D64F(Code_Near_Jump)
  FFF1D653  EF61              mov.l   r6, r1
  FFF1D655  3F6605            rtsd    #14h, r6-r6
