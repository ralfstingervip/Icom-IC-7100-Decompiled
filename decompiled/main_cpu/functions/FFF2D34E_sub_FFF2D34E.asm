; ============================================================================
; Function: sub_FFF2D34E
; Address:  0xFFF2D34E - 0xFFF2D383 (size=53 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF15698 (sub_FFF15698) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF686A4 (sub_FFF686A4) [Code_Near_Call]
; ============================================================================

sub_FFF2D34E:
  ; XREF IN: 0xFFF85C68(Data_Offset)
  FFF2D34E  6E68              pushm   r6-r8
  FFF2D350  EF28              mov.l   r2, r8
  FFF2D352  EF17              mov.l   r1, r7
  FFF2D354  054483FE          bsr.a   sub_FFF15698  ; XREF OUT: 0xFFF15698:sub_FFF15698
  FFF2D358  EF16              mov.l   r1, r6
  FFF2D35A  EF15              mov.l   r1, r5
  FFF2D35C  FB12A9170000      mov.l   #byte_17A9, r1  ; XREF OUT: 0x000017A9:byte_17A9
  FFF2D362  751518            mul     #18h, r5
  FFF2D365  4B51              add     r5, r1
  FFF2D367  754310            mov.l   #10h, r3
  FFF2D36A  EF72              mov.l   r7, r2
  FFF2D36C  058FE204          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF2D370  6101              cmp     #0, r1
  FFF2D372  11                beq.s   loc_FFF2D37B  ; XREF OUT: 0xFFF2D37B:loc_FFF2D37B
  FFF2D373  EF72              mov.l   r7, r2
  FFF2D375  EF61              mov.l   r6, r1
  FFF2D377  052DB303          bsr.a   sub_FFF686A4  ; XREF OUT: 0xFFF686A4:sub_FFF686A4
loc_FFF2D37B:
  ; XREF IN: 0xFFF2D372(Code_Near_Jump)
  FFF2D37B  F88404            mov.b   #4, [r8]
  FFF2D37E  6611              mov.l   #1, r1
  FFF2D380  3F6803            rtsd    #0Ch, r6-r8
