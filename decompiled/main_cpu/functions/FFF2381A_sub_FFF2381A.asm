; ============================================================================
; Function: sub_FFF2381A
; Address:  0xFFF2381A - 0xFFF23881 (size=103 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF0E487 (sub_FFF0E487) [Code_Near_Call]
;   -> 0xFFF1A920 (sub_FFF1A920) [Code_Near_Call]
;   -> 0xFFF1A938 (sub_FFF1A938) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF2381A:
  ; XREF IN: 0xFFF7F5AC(Data_Offset)
  FFF2381A  6E67              pushm   r6-r7
  FFF2381C  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF23822  B241              movu.b  8[r4], r1
  FFF23824  F54709            btst    #7, 9[r4].b
  FFF23827  FCDB22            scgeu.l r2
  FFF2382A  64F1              and     #0Fh, r1
  FFF2382C  055BACFE          bsr.a   sub_FFF0E487  ; XREF OUT: 0xFFF0E487:sub_FFF0E487
  FFF23830  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF23836  B245              movu.b  8[r4], r5
  FFF23838  FBF2E9D50000      mov.l   #byte_D5E9, r15  ; XREF OUT: 0x0000D5E9:byte_D5E9
  FFF2383E  6845              shlr    #4, r5
  FFF23840  EF17              mov.l   r1, r7
  FFF23842  5B56              movu.b  r5, r6
  FFF23844  EF12              mov.l   r1, r2
  FFF23846  58F1              movu.b  [r15], r1
  FFF23848  EF63              mov.l   r6, r3
  FFF2384A  05D670FF          bsr.a   sub_FFF1A920  ; XREF OUT: 0xFFF1A920:sub_FFF1A920
  FFF2384E  7551FF            cmp     #-1, r1
  FFF23851  1D                bne.s   loc_FFF23856  ; XREF OUT: 0xFFF23856:loc_FFF23856
  FFF23852  6606              mov.l   #0, r6
  FFF23854  2E19              bra.b   loc_FFF2386D  ; XREF OUT: 0xFFF2386D:loc_FFF2386D
loc_FFF23856:
  ; XREF IN: 0xFFF23851(Code_Near_Jump)
  FFF23856  FBF2E9D50000      mov.l   #byte_D5E9, r15  ; XREF OUT: 0x0000D5E9:byte_D5E9
  FFF2385C  6101              cmp     #0, r1
  FFF2385E  FCDB40            sceq.l  r4
  FFF23861  58F1              movu.b  [r15], r1
  FFF23863  EF72              mov.l   r7, r2
  FFF23865  EF63              mov.l   r6, r3
  FFF23867  05D170FF          bsr.a   sub_FFF1A938  ; XREF OUT: 0xFFF1A938:sub_FFF1A938
  FFF2386B  6616              mov.l   #1, r6
loc_FFF2386D:
  ; XREF IN: 0xFFF23854(Code_Near_Jump)
  FFF2386D  6602              mov.l   #0, r2
  FFF2386F  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF23875  6614              mov.l   #1, r4
  FFF23877  EF23              mov.l   r2, r3
  FFF23879  39D7B3            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2387C  EF61              mov.l   r6, r1
  FFF2387E  3F6702            rtsd    #8, r6-r7
