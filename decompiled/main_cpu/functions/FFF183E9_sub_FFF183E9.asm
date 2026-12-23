; ============================================================================
; Function: sub_FFF183E9
; Address:  0xFFF183E9 - 0xFFF18420 (size=55 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF183C7 (sub_FFF183BD) [Code_Near_Call]
;   <- 0xFFF183DD (sub_FFF183D3) [Code_Near_Call]
; ============================================================================

sub_FFF183E9:
  ; XREF IN: 0xFFF183C7(Code_Near_Call), 0xFFF183DD(Code_Near_Call)
  FFF183E9  EF13              mov.l   r1, r3
  FFF183EB  FB52BBD50000      mov.l   #byte_D5BB, r5  ; XREF OUT: 0x0000D5BB:byte_D5BB
  FFF183F1  5B22              movu.b  r2, r2
  FFF183F3  5851              movu.b  [r5], r1
  FFF183F5  EF35              mov.l   r3, r5
  FFF183F7  6102              cmp     #0, r2
  FFF183F9  2024              beq.b   loc_FFF1841D  ; XREF OUT: 0xFFF1841D:loc_FFF1841D
  FFF183FB  755161            cmp     #61h, r1 ; 'a'
  FFF183FE  291F              blt.b   loc_FFF1841D  ; XREF OUT: 0xFFF1841D:loc_FFF1841D
  FFF18400  FB520889F8FF      mov.l   #unk_FFF88908, r5  ; XREF OUT: 0xFFF88908:unk_FFF88908
  FFF18406  FED154            movu.w  [r1, r5], r4
  FFF18409  5B33              movu.b  r3, r3
  FFF1840B  FF3534            mul     r3, r4, r5
  FFF1840E  FD78850001        div     #100h, r5
  FFF18413  6103              cmp     #0, r3
  FFF18415  10                beq.s   loc_FFF1841D  ; XREF OUT: 0xFFF1841D:loc_FFF1841D
  FFF18416  5B55              movu.b  r5, r5
  FFF18418  6105              cmp     #0, r5
  FFF1841A  1B                bne.s   loc_FFF1841D  ; XREF OUT: 0xFFF1841D:loc_FFF1841D
  FFF1841B  6615              mov.l   #1, r5
loc_FFF1841D:
  ; XREF IN: 0xFFF183F9(Code_Near_Jump), 0xFFF183FE(Code_Near_Jump), 0xFFF18415(Code_Near_Jump), 0xFFF1841A(Code_Near_Jump)
  FFF1841D  5B51              movu.b  r5, r1
  FFF1841F  02                rts
