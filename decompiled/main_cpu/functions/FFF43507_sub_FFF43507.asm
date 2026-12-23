; ============================================================================
; Function: sub_FFF43507
; Address:  0xFFF43507 - 0xFFF43542 (size=59 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF10AAF (sub_FFF107BA) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1A79B (sub_FFF1A79B) [Code_Near_Call]
;   -> 0xFFF05D04 (sub_FFF05D04) [Code_Near_Jump]
; ============================================================================

sub_FFF43507:
  ; XREF IN: 0xFFF10AAF(Code_Near_Call), 0xFFF084E9(Data_Offset)
  FFF43507  5B15              movu.b  r1, r5
  FFF43509  751579            mul     #79h, r5 ; 'y'
  FFF4350C  6885              shlr    #8, r5
  FFF4350E  5B55              movu.b  r5, r5
  FFF43510  6355              mul     #5, r5
  FFF43512  72532C01          add     #12Ch, r5, r3
  FFF43516  5F33              movu.w  r3, r3
  FFF43518  FB22CFC00000      mov.l   #byte_C0CF, r2  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4351E  06C52302          cmp     4[r2].uw, r3
  FFF43522  201F              beq.b   loc_FFF43541  ; XREF OUT: 0xFFF43541:loc_FFF43541
  FFF43524  90A3              mov.w   r3, 4[r2]
  FFF43526  057572FD          bsr.a   sub_FFF1A79B  ; XREF OUT: 0xFFF1A79B:sub_FFF1A79B
  FFF4352A  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF43530  F057              bset    #7, [r5].b
  FFF43532  F056              bset    #6, [r5].b
  FFF43534  FB52C2890000      mov.l   #byte_89C2, r5  ; XREF OUT: 0x000089C2:byte_89C2
  FFF4353A  F456              btst    #6, [r5].b
  FFF4353C  15                beq.s   loc_FFF43541  ; XREF OUT: 0xFFF43541:loc_FFF43541
  FFF4353D  04C727FC          bra.a   sub_FFF05D04  ; XREF OUT: 0xFFF05D04:sub_FFF05D04
loc_FFF43541:
  ; XREF IN: 0xFFF43522(Code_Near_Jump), 0xFFF4353C(Code_Near_Jump)
  FFF43541  02                rts
