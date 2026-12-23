; ============================================================================
; Function: sub_FFF190A8
; Address:  0xFFF190A8 - 0xFFF190F0 (size=72 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BD23 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF190A8:
  ; XREF IN: 0xFFF1BD23(Code_Near_Call)
  FFF190A8  7EA6              push.l  r6
  FFF190AA  6656              mov.l   #5, r6
  FFF190AC  FBF27AD40000      mov.l   #byte_D47A, r15  ; XREF OUT: 0x0000D47A:byte_D47A
  FFF190B2  FB2275D40000      mov.l   #byte_D475, r2  ; XREF OUT: 0x0000D475:byte_D475
  FFF190B8  FB1270D40000      mov.l   #byte_D470, r1  ; XREF OUT: 0x0000D470:byte_D470
  FFF190BE  FB326BD40000      mov.l   #byte_D46B, r3  ; XREF OUT: 0x0000D46B:byte_D46B
  FFF190C4  FB42E42C0000      mov.l   #byte_2CE4, r4  ; XREF OUT: 0x00002CE4:byte_2CE4
loc_FFF190CA:
  ; XREF IN: 0xFFF190E2(Code_Near_Jump)
  FFF190CA  FD3835            movu.b  [r3+], r5
  FFF190CD  D345              mov.w   r5, [r4]
  FFF190CF  FD3815            movu.b  [r1+], r5
  FFF190D2  904D              mov.w   r5, 2[r4]
  FFF190D4  FD3825            movu.b  [r2+], r5
  FFF190D7  90C5              mov.w   r5, 4[r4]
  FFF190D9  FD38F5            movu.b  [r15+], r5
  FFF190DC  90CD              mov.w   r5, 6[r4]
  FFF190DE  6284              add     #8, r4
  FFF190E0  6016              sub     #1, r6
  FFF190E2  21E8              bne.b   loc_FFF190CA  ; XREF OUT: 0xFFF190CA:loc_FFF190CA
  FFF190E4  FB423EAA0000      mov.l   #byte_AA3E, r4  ; XREF OUT: 0x0000AA3E:byte_AA3E
  FFF190EA  F84401            mov.b   #1, [r4]
  FFF190ED  3F6601            rtsd    #4, r6-r6
