; ============================================================================
; Function: sub_FFF63429
; Address:  0xFFF63429 - 0xFFF634B1 (size=136 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF63922 (sub_FFF6386A) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF613DD (sub_FFF613DD) [Code_Near_Call]
;   -> 0xFFF62817 (sub_FFF62817) [Code_Near_Call]
; ============================================================================

sub_FFF63429:
  ; XREF IN: 0xFFF63922(Code_Near_Call)
  FFF63429  6E69              pushm   r6-r9
  FFF6342B  EF47              mov.l   r4, r7
  FFF6342D  EF26              mov.l   r2, r6
  FFF6342F  5B19              movu.b  r1, r9
  FFF63431  FB12D0190000      mov.l   #byte_19D0, r1  ; XREF OUT: 0x000019D0:byte_19D0
  FFF63437  EF38              mov.l   r3, r8
  FFF63439  05C199FF          bsr.a   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF6343D  FB32D0190000      mov.l   #byte_19D0, r3  ; XREF OUT: 0x000019D0:byte_19D0
  FFF63443  EF61              mov.l   r6, r1
  FFF63445  EF72              mov.l   r7, r2
  FFF63447  0596DFFF          bsr.a   sub_FFF613DD  ; XREF OUT: 0xFFF613DD:sub_FFF613DD
  FFF6344B  E381              mov.l   r1, [r8]
  FFF6344D  754244            mov.l   #44h, r2 ; 'D'
  FFF63450  39C7F3            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF63453  EF13              mov.l   r1, r3
  FFF63455  7501FB            cmp     #-5, r1
  FFF63458  2128              bne.b   loc_FFF63480  ; XREF OUT: 0xFFF63480:loc_FFF63480
  FFF6345A  EF95              mov.l   r9, r5
  FFF6345C  FB421C78F8FF      mov.l   #unk_FFF8781C, r4  ; XREF OUT: 0xFFF8781C:unk_FFF8781C
  FFF63462  751544            mul     #44h, r5 ; 'D'
  FFF63465  4B54              add     r5, r4
  FFF63467  A945              mov.l   10h[r4], r5
  FFF63469  6602              mov.l   #0, r2
  FFF6346B  E352              mov.l   r2, [r5]
  FFF6346D  A8CD              mov.l   0Ch[r4], r5
  FFF6346F  C352              mov.b   r2, [r5]
  FFF63471  A84D              mov.l   4[r4], r5
  FFF63473  C352              mov.b   r2, [r5]
  FFF63475  A9CD              mov.l   1Ch[r4], r5
  FFF63477  F85601            mov.l   #1, [r5]
  FFF6347A  AB45              mov.l   30h[r4], r5
  FFF6347C  C352              mov.b   r2, [r5]
  FFF6347E  2E2E              bra.b   loc_FFF634AC  ; XREF OUT: 0xFFF634AC:loc_FFF634AC
loc_FFF63480:
  ; XREF IN: 0xFFF63458(Code_Near_Jump)
  FFF63480  6103              cmp     #0, r3
  FFF63482  200D              beq.b   loc_FFF6348F  ; XREF OUT: 0xFFF6348F:loc_FFF6348F
  FFF63484  FB42271A0100      mov.l   #byte_11A27, r4  ; XREF OUT: 0x00011A27:byte_11A27
  FFF6348A  F84401            mov.b   #1, [r4]
  FFF6348D  2E1F              bra.b   loc_FFF634AC  ; XREF OUT: 0xFFF634AC:loc_FFF634AC
loc_FFF6348F:
  ; XREF IN: 0xFFF63482(Code_Near_Jump)
  FFF6348F  EF95              mov.l   r9, r5
  FFF63491  FB421C78F8FF      mov.l   #unk_FFF8781C, r4  ; XREF OUT: 0xFFF8781C:unk_FFF8781C
  FFF63497  751544            mul     #44h, r5 ; 'D'
  FFF6349A  4B54              add     r5, r4
  FFF6349C  A9C5              mov.l   18h[r4], r5
  FFF6349E  FB12D0190000      mov.l   #byte_19D0, r1  ; XREF OUT: 0x000019D0:byte_19D0
  FFF634A4  E11504            mov.l   10h[r1], [r5]
  FFF634A7  A8CD              mov.l   0Ch[r4], r5
  FFF634A9  F85401            mov.b   #1, [r5]
loc_FFF634AC:
  ; XREF IN: 0xFFF6347E(Code_Near_Jump), 0xFFF6348D(Code_Near_Jump)
  FFF634AC  EF31              mov.l   r3, r1
  FFF634AE  3F6904            rtsd    #10h, r6-r9
