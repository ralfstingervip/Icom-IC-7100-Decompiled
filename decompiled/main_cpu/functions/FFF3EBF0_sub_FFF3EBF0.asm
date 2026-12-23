; ============================================================================
; Function: sub_FFF3EBF0
; Address:  0xFFF3EBF0 - 0xFFF3EC1D (size=45 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF07C5F (sub_FFF07C12) [Code_Near_Call]
;   <- 0xFFF21858 (sub_FFF21847) [Code_Near_Call]
;   <- 0xFFF21943 (sub_FFF2193A) [Code_Near_Call]
;   <- 0xFFF22951 (sub_FFF228EB) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF3EB9D (sub_FFF3EB9D) [Code_Near_Call]
;   -> 0xFFF3EB45 (sub_FFF3EB45) [Code_Near_Call]
;   -> 0xFFF3D9C6 (sub_FFF3D9C6) [Code_Near_Call]
;   -> 0xFFF06ECA (sub_FFF06ECA) [Code_Near_Call]
;   -> 0xFFF06F11 (sub_FFF06F11) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3ED2C (sub_FFF3ED2C) [Code_Near_Call]
;   -> 0xFFF3EF3B (sub_FFF3EF3B) [Code_Near_Call]
; ============================================================================

sub_FFF3EBF0:
  ; XREF IN: 0xFFF07C5F(Code_Near_Call), 0xFFF21858(Code_Near_Call), 0xFFF21943(Code_Near_Call), 0xFFF22951(Code_Near_Call)
  FFF3EBF0  7EA6              push.l  r6
  FFF3EBF2  39ABFF            bsr.w   sub_FFF3EB9D  ; XREF OUT: 0xFFF3EB9D:sub_FFF3EB9D
  FFF3EBF5  EF16              mov.l   r1, r6
  FFF3EBF7  6101              cmp     #0, r1
  FFF3EBF9  211F              bne.b   loc_FFF3EC18  ; XREF OUT: 0xFFF3EC18:loc_FFF3EC18
  FFF3EBFB  394AFF            bsr.w   sub_FFF3EB45  ; XREF OUT: 0xFFF3EB45:sub_FFF3EB45
  FFF3EBFE  05C8EDFF          bsr.a   sub_FFF3D9C6  ; XREF OUT: 0xFFF3D9C6:sub_FFF3D9C6
  FFF3EC02  05C882FC          bsr.a   sub_FFF06ECA  ; XREF OUT: 0xFFF06ECA:sub_FFF06ECA
  FFF3EC06  050B83FC          bsr.a   sub_FFF06F11  ; XREF OUT: 0xFFF06F11:sub_FFF06F11
  FFF3EC0A  392AFD            bsr.w   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF3EC0D  3905FE            bsr.w   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF3EC10  391C01            bsr.w   sub_FFF3ED2C  ; XREF OUT: 0xFFF3ED2C:sub_FFF3ED2C
  FFF3EC13  6611              mov.l   #1, r1
  FFF3EC15  392603            bsr.w   sub_FFF3EF3B  ; XREF OUT: 0xFFF3EF3B:sub_FFF3EF3B
loc_FFF3EC18:
  ; XREF IN: 0xFFF3EBF9(Code_Near_Jump)
  FFF3EC18  EF61              mov.l   r6, r1
  FFF3EC1A  3F6601            rtsd    #4, r6-r6
