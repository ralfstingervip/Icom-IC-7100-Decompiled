; ============================================================================
; Function: sub_FFF48938
; Address:  0xFFF48938 - 0xFFF489B9 (size=129 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF49004 (sub_FFF48F53) [Code_Near_Call]
;   <- 0xFFF4909F (sub_FFF49014) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AF11 (sub_FFF1AF11) [Code_Near_Call]
; ============================================================================

sub_FFF48938:
  ; XREF IN: 0xFFF49004(Code_Near_Call), 0xFFF4909F(Code_Near_Call)
  FFF48938  6E6A              pushm   r6-r10
  FFF4893A  EF28              mov.l   r2, r8
  FFF4893C  EF17              mov.l   r1, r7
  FFF4893E  EF39              mov.l   r3, r9
  FFF48940  711204            add     #4, r1, r2
  FFF48943  FB12AE390000      mov.l   #byte_39AE, r1  ; XREF OUT: 0x000039AE:byte_39AE
  FFF48949  6623              mov.l   #2, r3
  FFF4894B  EF4A              mov.l   r4, r10
  FFF4894D  05C425FD          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF48951  717202            add     #2, r7, r2
  FFF48954  FB12AF390000      mov.l   #byte_39AF, r1  ; XREF OUT: 0x000039AF:byte_39AF
  FFF4895A  6623              mov.l   #2, r3
  FFF4895C  05B525FD          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF48960  EF72              mov.l   r7, r2
  FFF48962  FB12B0390000      mov.l   #byte_39B0, r1  ; XREF OUT: 0x000039B0:byte_39B0
  FFF48968  6623              mov.l   #2, r3
  FFF4896A  05A725FD          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF4896E  EF82              mov.l   r8, r2
  FFF48970  FB12B1390000      mov.l   #byte_39B1, r1  ; XREF OUT: 0x000039B1:byte_39B1
  FFF48976  6623              mov.l   #2, r3
  FFF48978  059925FD          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF4897C  718202            add     #2, r8, r2
  FFF4897F  FB12B2390000      mov.l   #byte_39B2, r1  ; XREF OUT: 0x000039B2:byte_39B2
  FFF48985  6623              mov.l   #2, r3
  FFF48987  058A25FD          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF4898B  718304            add     #4, r8, r3
  FFF4898E  6652              mov.l   #5, r2
  FFF48990  6606              mov.l   #0, r6
loc_FFF48992:
  ; XREF IN: 0xFFF489A0(Code_Near_Jump)
  FFF48992  FD3835            movu.b  [r3+], r5
  FFF48995  EF64              mov.l   r6, r4
  FFF48997  63A4              mul     #0Ah, r4
  FFF48999  7156D0            add     #-30h, r5, r6
  FFF4899C  4B46              add     r4, r6
  FFF4899E  6012              sub     #1, r2
  FFF489A0  21F2              bne.b   loc_FFF48992  ; XREF OUT: 0xFFF48992:loc_FFF48992
  FFF489A2  FB52AE390000      mov.l   #byte_39AE, r5  ; XREF OUT: 0x000039AE:byte_39AE
  FFF489A8  7C0A              btst    #0, r10
  FFF489AA  FCFD5212          bmgeu   #7, 12h[r5].b
  FFF489AE  F15512            bset    #5, 12h[r5].b
  FFF489B1  90DE              mov.w   r6, 6[r5]
  FFF489B3  C75908            mov.b   r9, 8[r5]
  FFF489B6  3F6A05            rtsd    #14h, r6-r10
