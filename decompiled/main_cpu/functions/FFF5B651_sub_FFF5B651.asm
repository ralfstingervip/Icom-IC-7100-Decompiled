; ============================================================================
; Function: sub_FFF5B651
; Address:  0xFFF5B651 - 0xFFF5B712 (size=193 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF556C7 (sub_FFF556B8) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF5BB70 (sub_FFF5BB70) [Code_Near_Call]
;   -> 0xFFF5C1D3 (sub_FFF5C1D3) [Code_Near_Call]
;   -> 0xFFF5C24B (sub_FFF5C24B) [Code_Near_Call]
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Call]
;   -> 0xFFF5C07A (sub_FFF5C07A) [Code_Near_Call]
; ============================================================================

sub_FFF5B651:
  ; XREF IN: 0xFFF556C7(Code_Near_Call)
  FFF5B651  6E6C              pushm   r6-r12
  FFF5B653  5B1C              movu.b  r1, r12
  FFF5B655  EFC1              mov.l   r12, r1
  FFF5B657  391905            bsr.w   sub_FFF5BB70  ; XREF OUT: 0xFFF5BB70:sub_FFF5BB70
  FFF5B65A  EF16              mov.l   r1, r6
  FFF5B65C  6111              cmp     #1, r1
  FFF5B65E  2805              bge.b   loc_FFF5B663  ; XREF OUT: 0xFFF5B663:loc_FFF5B663
  FFF5B660  38AF00            bra.w   loc_FFF5B70F  ; XREF OUT: 0xFFF5B70F:loc_FFF5B70F
loc_FFF5B663:
  ; XREF IN: 0xFFF5B65E(Code_Near_Jump)
  FFF5B663  FB5297C70000      mov.l   #byte_C797, r5  ; XREF OUT: 0x0000C797:byte_C797
  FFF5B669  4BC5              add     r12, r5
  FFF5B66B  EFC1              mov.l   r12, r1
  FFF5B66D  5A5AC909          movu.b  9C9h[r5], r10
  FFF5B671  39620B            bsr.w   sub_FFF5C1D3  ; XREF OUT: 0xFFF5C1D3:sub_FFF5C1D3
  FFF5B674  EFC1              mov.l   r12, r1
  FFF5B676  39D50B            bsr.w   sub_FFF5C24B  ; XREF OUT: 0xFFF5C24B:sub_FFF5C24B
  FFF5B679  FF29A6            add     r10, r6, r9
  FFF5B67C  6019              sub     #1, r9
  FFF5B67E  5B99              movu.b  r9, r9
  FFF5B680  EFA8              mov.l   r10, r8
  FFF5B682  FB721EFF0000      mov.l   #byte_FF1E, r7  ; XREF OUT: 0x0000FF1E:byte_FF1E
  FFF5B688  FBB2FCD00000      mov.l   #byte_D0FC, r11  ; XREF OUT: 0x0000D0FC:byte_D0FC
  FFF5B68E  2E0F              bra.b   loc_FFF5B69D  ; XREF OUT: 0xFFF5B69D:loc_FFF5B69D
loc_FFF5B690:
  ; XREF IN: 0xFFF5B6A1(Code_Near_Jump)
  FFF5B690  FEC8B2            movu.b  [r8, r11], r2
  FFF5B693  6613              mov.l   #1, r3
  FFF5B695  EF71              mov.l   r7, r1
  FFF5B697  0509F4FB          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF5B69B  6218              add     #1, r8
loc_FFF5B69D:
  ; XREF IN: 0xFFF5B68E(Code_Near_Jump)
  FFF5B69D  5B88              movu.b  r8, r8
  FFF5B69F  4798              cmp     r9, r8
  FFF5B6A1  2BEF              ble.b   loc_FFF5B690  ; XREF OUT: 0xFFF5B690:loc_FFF5B690
  FFF5B6A3  71B401            add     #1, r11, r4
  FFF5B6A6  FF2FBA            add     r11, r10, r15
  FFF5B6A9  4B94              add     r9, r4
  FFF5B6AB  6219              add     #1, r9
  FFF5B6AD  754364            mov.l   #64h, r3 ; 'd'
  FFF5B6B0  4393              sub     r9, r3
  FFF5B6B2  474F              cmp     r4, r15
  FFF5B6B4  2A0A              bgt.b   loc_FFF5B6BE  ; XREF OUT: 0xFFF5B6BE:loc_FFF5B6BE
  FFF5B6B6  EFF1              mov.l   r15, r1
  FFF5B6B8  EF42              mov.l   r4, r2
  FFF5B6BA  7F8F              smovf
  FFF5B6BC  2E0E              bra.b   loc_FFF5B6CA  ; XREF OUT: 0xFFF5B6CA:loc_FFF5B6CA
loc_FFF5B6BE:
  ; XREF IN: 0xFFF5B6B4(Code_Near_Jump)
  FFF5B6BE  FF21F3            add     r15, r3, r1
  FFF5B6C1  FF2243            add     r4, r3, r2
  FFF5B6C4  6011              sub     #1, r1
  FFF5B6C6  6012              sub     #1, r2
  FFF5B6C8  7F8B              smovb
loc_FFF5B6CA:
  ; XREF IN: 0xFFF5B6BC(Code_Near_Jump)
  FFF5B6CA  FB421EFF0000      mov.l   #byte_FF1E, r4  ; XREF OUT: 0x0000FF1E:byte_FF1E
  FFF5B6D0  B34D              movu.b  0Dh[r4], r5
  FFF5B6D2  EF63              mov.l   r6, r3
  FFF5B6D4  4365              sub     r6, r5
  FFF5B6D6  5B51              movu.b  r5, r1
  FFF5B6D8  834D              mov.b   r5, 0Dh[r4]
  FFF5B6DA  4BB1              add     r11, r1
  FFF5B6DC  7542FF            mov.l   #-1, r2
  FFF5B6DF  7F88              sstr.b
  FFF5B6E1  FB2260D10000      mov.l   #byte_D160, r2  ; XREF OUT: 0x0000D160:byte_D160
  FFF5B6E7  7545FF            mov.l   #-1, r5
  FFF5B6EA  FE0C25            mov.b   r5, [r12, r2]
  FFF5B6ED  EFC3              mov.l   r12, r3
  FFF5B6EF  2E12              bra.b   loc_FFF5B701  ; XREF OUT: 0xFFF5B701:loc_FFF5B701
loc_FFF5B6F1:
  ; XREF IN: 0xFFF5B706(Code_Near_Jump)
  FFF5B6F1  FF2423            add     r2, r3, r4
  FFF5B6F4  5845              movu.b  [r4], r5
  FFF5B6F6  755564            cmp     #64h, r5 ; 'd'
  FFF5B6F9  2206              bgeu.b  loc_FFF5B6FF  ; XREF OUT: 0xFFF5B6FF:loc_FFF5B6FF
  FFF5B6FB  4365              sub     r6, r5
  FFF5B6FD  C345              mov.b   r5, [r4]
loc_FFF5B6FF:
  ; XREF IN: 0xFFF5B6F9(Code_Near_Jump)
  FFF5B6FF  6213              add     #1, r3
loc_FFF5B701:
  ; XREF IN: 0xFFF5B6EF(Code_Near_Jump)
  FFF5B701  5B33              movu.b  r3, r3
  FFF5B703  75531B            cmp     #1Bh, r3
  FFF5B706  23EB              bltu.b  loc_FFF5B6F1  ; XREF OUT: 0xFFF5B6F1:loc_FFF5B6F1
  FFF5B708  EFB1              mov.l   r11, r1
  FFF5B70A  6602              mov.l   #0, r2
  FFF5B70C  396E09            bsr.w   sub_FFF5C07A  ; XREF OUT: 0xFFF5C07A:sub_FFF5C07A
loc_FFF5B70F:
  ; XREF IN: 0xFFF5B660(Code_Near_Jump)
  FFF5B70F  3F6C07            rtsd    #1Ch, r6-r12
