; ============================================================================
; Function: sub_2A629
; Address:  0x0002A629 - 0x0002A6B1 (size=136 bytes, chunks=1)
; Callers (7):
;   <- 0x00020F16 (sub_20EEE) [Code_Near_Call]
;   <- 0x00020F2E (sub_20EEE) [Code_Near_Call]
;   <- 0x0002144C (sub_213DB) [Code_Near_Call]
;   <- 0x00021678 (sub_21602) [Code_Near_Call]
;   <- 0x00021699 (sub_21602) [Code_Near_Call]
;   <- 0x00021707 (sub_21602) [Code_Near_Call]
;   <- 0x00021841 (sub_2181A) [Code_Near_Call]
; ============================================================================

sub_2A629:
  ; XREF IN: 0x00020F16(Code_Near_Call), 0x00020F2E(Code_Near_Call), 0x0002144C(Code_Near_Call), 0x00021678(Code_Near_Call), 0x00021699(Code_Near_Call), 0x00021707(Code_Near_Call), 0x00021841(Code_Near_Call)
  0002A629  760080A8          mov     #80h, AR2
  0002A62D  12A440            cmp     AR2 < T0, TC1
  0002A630  046455            bcc     loc_2A688, TC1  ; XREF OUT: 0x0002A688:loc_2A688
  0002A633  760040A8          mov     #40h, AR2
  0002A637  12A440            cmp     AR2 < T0, TC1
  0002A63A  046447            bcc     loc_2A684, TC1  ; XREF OUT: 0x0002A684:loc_2A684
  0002A63D  760020A8          mov     #20h, AR2
  0002A641  12A440            cmp     AR2 < T0, TC1
  0002A644  046439            bcc     loc_2A680, TC1  ; XREF OUT: 0x0002A680:loc_2A680
  0002A647  760010A8          mov     #10h, AR2
  0002A64B  12A440            cmp     AR2 < T0, TC1
  0002A64E  04642B            bcc     loc_2A67C, TC1  ; XREF OUT: 0x0002A67C:loc_2A67C
  0002A651  3C8A              mov     #8, AR2
  0002A653  12A440            cmp     AR2 < T0, TC1
  0002A656  04641F            bcc     loc_2A678, TC1  ; XREF OUT: 0x0002A678:loc_2A678
  0002A659  3C4A              mov     #4, AR2
  0002A65B  12A440            cmp     AR2 < T0, TC1
  0002A65E  046413            bcc     loc_2A674, TC1  ; XREF OUT: 0x0002A674:loc_2A674
  0002A661  3C2A              mov     #2, AR2
  0002A663  12A440            cmp     AR2 < T0, TC1
  0002A666  046421            bcc     loc_2A68A, TC1  ; XREF OUT: 0x0002A68A:loc_2A68A
  0002A669  1248A0            cmp     T0 >= AR2, TC1
  0002A66C  3C0A              mov     #0, AR2
  0002A66E  3C1A              mov     #1, AR2
  0002A670  9EE4              xccpart TC1
  0002A672  4A16              b       loc_2A68A  ; XREF OUT: 0x0002A68A:loc_2A68A
loc_2A674:
  ; XREF IN: 0x0002A65E(Code_Near_Jump)
  0002A674  4A12              b       loc_2A68A  ; XREF OUT: 0x0002A68A:loc_2A68A
  0002A676  3D3A              || mov #3, AR2
loc_2A678:
  ; XREF IN: 0x0002A656(Code_Near_Jump)
  0002A678  4A0E              b       loc_2A68A  ; XREF OUT: 0x0002A68A:loc_2A68A
  0002A67A  3D4A              || mov #4, AR2
loc_2A67C:
  ; XREF IN: 0x0002A64E(Code_Near_Jump)
  0002A67C  4A0A              b       loc_2A68A  ; XREF OUT: 0x0002A68A:loc_2A68A
  0002A67E  3D5A              || mov #5, AR2
loc_2A680:
  ; XREF IN: 0x0002A644(Code_Near_Jump)
  0002A680  4A06              b       loc_2A68A  ; XREF OUT: 0x0002A68A:loc_2A68A
  0002A682  3D6A              || mov #6, AR2
loc_2A684:
  ; XREF IN: 0x0002A63A(Code_Near_Jump)
  0002A684  4A02              b       loc_2A68A  ; XREF OUT: 0x0002A68A:loc_2A68A
  0002A686  3D7A              || mov #7, AR2
loc_2A688:
  ; XREF IN: 0x0002A630(Code_Near_Jump)
  0002A688  3C8A              mov     #8, AR2
loc_2A68A:
  ; XREF IN: 0x0002A666(Code_Near_Jump), 0x0002A672(Code_Near_Jump), 0x0002A674(Code_Near_Jump), 0x0002A678(Code_Near_Jump), 0x0002A67C(Code_Near_Jump), 0x0002A680(Code_Near_Jump), 0x0002A684(Code_Near_Jump)
  0002A68A  3C00              mov     #0, AC0
  0002A68C  043411            bcc     loc_2A6A0, T0 <= #0  ; XREF OUT: 0x0002A6A0:loc_2A6A0
  0002A68F  7C0001B4          sub     #1, T0, AR3
  0002A693  52BE              mov     AR3, BRC0
  0002A695  4A85              rptblocal loc_2A69E  ; XREF OUT: 0x0002A69E:loc_2A69E
  0002A697  35A5              || neg AR2, T1
  0002A699  ED0318            mov     dbl(*AR0+), AC1
  0002A69C  5C55              sfts    AC1, T1
loc_2A69E:
  ; XREF IN: 0x0002A695(Data_Informational)
  0002A69E  2410              add     AC1, AC0
loc_2A6A0:
  ; XREF IN: 0x0002A68C(Code_Near_Jump)
  0002A6A0  D621AA            add     *AR1, AR2
  0002A6A3  114500            || sfts AC0, #0, AC1
  0002A6A6  101810            exp     AC1, T1
  0002A6A9  265A              sub     T1, AR2
  0002A6AB  CA21              mov     AR2, *AR1
  0002A6AD  5C05              sfts    AC0, T1
  0002A6AF  4804              ret
