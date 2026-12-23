; ============================================================================
; Function: sub_FFF1D5ED
; Address:  0xFFF1D5ED - 0xFFF1D620 (size=51 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1B64F (sub_FFF1B612) [Code_Near_Call]
;   <- 0xFFF1B901 (sub_FFF1B771) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9B4B8: 'PartialVFO Rst'
; ============================================================================

sub_FFF1D5ED:
  ; XREF IN: 0xFFF1B64F(Code_Near_Call), 0xFFF1B901(Code_Near_Call)
  FFF1D5ED  7100F0            add     #-10h, sp, sp
  FFF1D5F0  6605              mov.l   #0, r5
  FFF1D5F2  7351F0FB01        add     #1FBF0h, r5, r1
  FFF1D5F7  EF02              mov.l   sp, r2
  FFF1D5F9  4351              sub     r5, r1
  FFF1D5FB  754310            mov.l   #10h, r3
  FFF1D5FE  05B09FFF          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF1D602  EF02              mov.l   sp, r2
  FFF1D604  FB12B8B4F9FF      mov.l   #aPartialvfoRst, r1; "PartialVFO Rst"  ; XREF OUT: 0xFFF9B4B8:aPartialvfoRst
  FFF1D60A  6673              mov.l   #7, r3
  FFF1D60C  05EFDF05          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF1D610  6101              cmp     #0, r1
  FFF1D612  2909              blt.b   loc_FFF1D61B  ; XREF OUT: 0xFFF1D61B:loc_FFF1D61B
  FFF1D614  6101              cmp     #0, r1
  FFF1D616  FCDB1A            scgt.l  r1
  FFF1D619  6704              rtsd    #4
loc_FFF1D61B:
  ; XREF IN: 0xFFF1D612(Code_Near_Jump)
  FFF1D61B  FB16FF            mov.l   #-1, r1
  FFF1D61E  6704              rtsd    #4
