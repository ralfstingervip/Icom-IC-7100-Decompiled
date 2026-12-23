; ============================================================================
; Function: sub_FFF76DE7
; Address:  0xFFF76DE7 - 0xFFF76E97 (size=176 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF76EA1 (sub_FFF76E97) [Code_Near_Jump]
;   <- 0xFFF76F4E (sub_FFF76F3C) [Code_Near_Call]
;   <- 0xFFF76F7C (sub_FFF76F5E) [Code_Near_Call]
;   <- 0xFFF76FA5 (sub_FFF76F8C) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF76D3E (sub_FFF76D3E) [Code_Near_Call]
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
;   -> 0xFFF77D12 (sub_FFF77D12) [Code_Near_Call]
; ============================================================================

sub_FFF76DE7:
  ; XREF IN: 0xFFF76EA1(Code_Near_Jump), 0xFFF76F4E(Code_Near_Call), 0xFFF76F7C(Code_Near_Call), 0xFFF76FA5(Code_Near_Call)
  FFF76DE7  6E6B              pushm   r6-r11
  FFF76DE9  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF76DEF  EF18              mov.l   r1, r8
  FFF76DF1  EC5B              mov.l   [r5], r11
  FFF76DF3  6609              mov.l   #0, r9
  FFF76DF5  6101              cmp     #0, r1
  FFF76DF7  210C              bne.b   loc_FFF76E03  ; XREF OUT: 0xFFF76E03:loc_FFF76E03
  FFF76DF9  3945FF            bsr.w   sub_FFF76D3E  ; XREF OUT: 0xFFF76D3E:sub_FFF76D3E
  FFF76DFC  EF18              mov.l   r1, r8
  FFF76DFE  6101              cmp     #0, r1
  FFF76E00  3A8D00            beq.w   loc_FFF76E8D  ; XREF OUT: 0xFFF76E8D:loc_FFF76E8D
loc_FFF76E03:
  ; XREF IN: 0xFFF76DF7(Code_Near_Jump)
  FFF76E03  ED8104            mov.l   10h[r8], r1
  FFF76E06  6101              cmp     #0, r1
  FFF76E08  201A              beq.b   loc_FFF76E22  ; XREF OUT: 0xFFF76E22:loc_FFF76E22
  FFF76E0A  7501FF            cmp     #-1, r1
  FFF76E0D  2011              beq.b   loc_FFF76E1E  ; XREF OUT: 0xFFF76E1E:loc_FFF76E1E
  FFF76E0F  B81D              movu.w  2[r1], r5
  FFF76E11  7C05              btst    #0, r5
  FFF76E13  16                beq.s   loc_FFF76E19  ; XREF OUT: 0xFFF76E19:loc_FFF76E19
  FFF76E14  FB9AF5B9          mov.l   #-460Bh, r9
  FFF76E18  0A                bra.s   loc_FFF76E22  ; XREF OUT: 0xFFF76E22:loc_FFF76E22
loc_FFF76E19:
  ; XREF IN: 0xFFF76E13(Code_Near_Jump)
  FFF76E19  6602              mov.l   #0, r2
  FFF76E1B  390D08            bsr.w   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
loc_FFF76E1E:
  ; XREF IN: 0xFFF76E0D(Code_Near_Jump)
  FFF76E1E  F9860400          mov.l   #0, 10h[r8]
loc_FFF76E22:
  ; XREF IN: 0xFFF76E08(Code_Near_Jump), 0xFFF76E18(Code_Near_Jump)
  FFF76E22  ED8503            mov.l   0Ch[r8], r5
  FFF76E25  6105              cmp     #0, r5
  FFF76E27  2036              beq.b   loc_FFF76E5D  ; XREF OUT: 0xFFF76E5D:loc_FFF76E5D
  FFF76E29  FB52F87EF8FF      mov.l   #unk_FFF87EF8, r5  ; XREF OUT: 0xFFF87EF8:unk_FFF87EF8
  FFF76E2F  ED5A07            mov.l   1Ch[r5], r10
  FFF76E32  EDB60D            mov.l   34h[r11], r6
  FFF76E35  6607              mov.l   #0, r7
  FFF76E37  2E1B              bra.b   loc_FFF76E52  ; XREF OUT: 0xFFF76E52:loc_FFF76E52
loc_FFF76E39:
  ; XREF IN: 0xFFF76E54(Code_Near_Jump)
  FFF76E39  06856803          cmp     0Ch[r6].l, r8
  FFF76E3D  2110              bne.b   loc_FFF76E4D  ; XREF OUT: 0xFFF76E4D:loc_FFF76E4D
  FFF76E3F  6602              mov.l   #0, r2
  FFF76E41  EF61              mov.l   r6, r1
  FFF76E43  39CF0E            bsr.w   sub_FFF77D12  ; XREF OUT: 0xFFF77D12:sub_FFF77D12
  FFF76E46  6101              cmp     #0, r1
  FFF76E48  15                beq.s   loc_FFF76E4D  ; XREF OUT: 0xFFF76E4D:loc_FFF76E4D
  FFF76E49  FB9AF5B9          mov.l   #-460Bh, r9
loc_FFF76E4D:
  ; XREF IN: 0xFFF76E3D(Code_Near_Jump), 0xFFF76E48(Code_Near_Jump)
  FFF76E4D  6217              add     #1, r7
  FFF76E4F  716610            add     #10h, r6, r6
loc_FFF76E52:
  ; XREF IN: 0xFFF76E37(Code_Near_Jump)
  FFF76E52  47A7              cmp     r10, r7
  FFF76E54  29E5              blt.b   loc_FFF76E39  ; XREF OUT: 0xFFF76E39:loc_FFF76E39
  FFF76E56  6109              cmp     #0, r9
  FFF76E58  1D                bne.s   loc_FFF76E5D  ; XREF OUT: 0xFFF76E5D:loc_FFF76E5D
  FFF76E59  F9860300          mov.l   #0, 0Ch[r8]
loc_FFF76E5D:
  ; XREF IN: 0xFFF76E27(Code_Near_Jump), 0xFFF76E58(Code_Near_Jump)
  FFF76E5D  6109              cmp     #0, r9
  FFF76E5F  2133              bne.b   loc_FFF76E92  ; XREF OUT: 0xFFF76E92:loc_FFF76E92
  FFF76E61  F886FF            mov.l   #-1, [r8]
  FFF76E64  ED8405            mov.l   14h[r8], r4
  FFF76E67  ED8506            mov.l   18h[r8], r5
  FFF76E6A  6104              cmp     #0, r4
  FFF76E6C  11                beq.s   loc_FFF76E75  ; XREF OUT: 0xFFF76E75:loc_FFF76E75
  FFF76E6D  A1C5              mov.l   r5, 18h[r4]
  FFF76E6F  ED8405            mov.l   14h[r8], r4
  FFF76E72  ED8506            mov.l   18h[r8], r5
loc_FFF76E75:
  ; XREF IN: 0xFFF76E6C(Code_Near_Jump)
  FFF76E75  6105              cmp     #0, r5
  FFF76E77  14                beq.s   loc_FFF76E7B  ; XREF OUT: 0xFFF76E7B:loc_FFF76E7B
  FFF76E78  A15C              mov.l   r4, 14h[r5]
  FFF76E7A  0C                bra.s   loc_FFF76E7E  ; XREF OUT: 0xFFF76E7E:loc_FFF76E7E
loc_FFF76E7B:
  ; XREF IN: 0xFFF76E77(Code_Near_Jump)
  FFF76E7B  E7B40B            mov.l   r4, 2Ch[r11]
loc_FFF76E7E:
  ; XREF IN: 0xFFF76E7A(Code_Near_Jump)
  FFF76E7E  F9860500          mov.l   #0, 14h[r8]
  FFF76E82  F9860600          mov.l   #0, 18h[r8]
  FFF76E86  E5B80C05          mov.l   30h[r11], 14h[r8]
  FFF76E8A  E7B80C            mov.l   r8, 30h[r11]
loc_FFF76E8D:
  ; XREF IN: 0xFFF76E00(Code_Near_Jump)
  FFF76E8D  6601              mov.l   #0, r1
  FFF76E8F  3F6B06            rtsd    #18h, r6-r11
loc_FFF76E92:
  ; XREF IN: 0xFFF76E5F(Code_Near_Jump)
  FFF76E92  EF91              mov.l   r9, r1
  FFF76E94  3F6B06            rtsd    #18h, r6-r11
