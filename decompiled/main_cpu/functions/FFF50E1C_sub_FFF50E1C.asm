; ============================================================================
; Function: sub_FFF50E1C
; Address:  0xFFF50E1C - 0xFFF50ED5 (size=185 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38A4F (sub_FFF38A4B) [Code_Near_Call]
; Callees (12):
;   -> 0xFFF59035 (sub_FFF59035) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF51CB3 (sub_FFF51CB3) [Code_Near_Call]
;   -> 0xFFF518BD (sub_FFF518BD) [Code_Near_Call]
;   -> 0xFFF51A23 (sub_FFF51A23) [Code_Near_Call]
;   -> 0xFFF5192B (sub_FFF5192B) [Code_Near_Call]
;   -> 0xFFF4D11F (sub_FFF4D11F) [Code_Near_Call]
;   -> 0xFFF4D283 (sub_FFF4D283) [Code_Near_Call]
;   -> 0xFFF51BA8 (sub_FFF51BA8) [Code_Near_Call]
;   -> 0xFFF3B6CF (sub_FFF3B6A6) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
;   -> 0xFFF50B97 (sub_FFF50B97) [Code_Near_Call]
; ============================================================================

sub_FFF50E1C:
  ; XREF IN: 0xFFF38A4F(Code_Near_Call)
  FFF50E1C  6E67              pushm   r6-r7
  FFF50E1E  FB72C40C0000      mov.l   #byte_CC4, r7  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF50E24  B87D              movu.w  2[r7], r5
  FFF50E26  6616              mov.l   #1, r6
  FFF50E28  06C97502          add     4[r7].uw, r5
  FFF50E2C  5F51              movu.w  r5, r1
  FFF50E2E  05078200          bsr.a   sub_FFF59035  ; XREF OUT: 0xFFF59035:sub_FFF59035
  FFF50E32  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF50E38  B94D              movu.w  0Ah[r4], r5
  FFF50E3A  755595            cmp     #-6Bh, r5
  FFF50E3D  1D                bne.s   loc_FFF50E42  ; XREF OUT: 0xFFF50E42:loc_FFF50E42
  FFF50E3E  0531B1FE          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF50E42:
  ; XREF IN: 0xFFF50E3D(Code_Near_Jump)
  FFF50E42  6601              mov.l   #0, r1
  FFF50E44  396F0E            bsr.w   sub_FFF51CB3  ; XREF OUT: 0xFFF51CB3:sub_FFF51CB3
  FFF50E47  B9FD              movu.w  0Eh[r7], r5
  FFF50E49  6105              cmp     #0, r5
  FFF50E4B  2128              bne.b   loc_FFF50E73  ; XREF OUT: 0xFFF50E73:loc_FFF50E73
  FFF50E4D  5975EC            movu.b  0ECh[r7], r5
  FFF50E50  6105              cmp     #0, r5
  FFF50E52  1E                bne.s   loc_FFF50E58  ; XREF OUT: 0xFFF50E58:loc_FFF50E58
  FFF50E53  3D7100            mov.w   #0, 2[r7]
  FFF50E56  2E62              bra.b   loc_FFF50EB8  ; XREF OUT: 0xFFF50EB8:loc_FFF50EB8
loc_FFF50E58:
  ; XREF IN: 0xFFF50E52(Code_Near_Jump)
  FFF50E58  39650A            bsr.w   sub_FFF518BD  ; XREF OUT: 0xFFF518BD:sub_FFF518BD
  FFF50E5B  C371              mov.b   r1, [r7]
  FFF50E5D  39C60B            bsr.w   sub_FFF51A23  ; XREF OUT: 0xFFF51A23:sub_FFF51A23
  FFF50E60  5872              movu.b  [r7], r2
  FFF50E62  FB12680D0000      mov.l   #byte_D68, r1  ; XREF OUT: 0x00000D68:byte_D68
  FFF50E68  39C30A            bsr.w   sub_FFF5192B  ; XREF OUT: 0xFFF5192B:sub_FFF5192B
  FFF50E6B  0504B1FE          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF50E6F  6606              mov.l   #0, r6
  FFF50E71  2E52              bra.b   loc_FFF50EC3  ; XREF OUT: 0xFFF50EC3:loc_FFF50EC3
loc_FFF50E73:
  ; XREF IN: 0xFFF50E4B(Code_Near_Jump)
  FFF50E73  B8FB              movu.w  6[r7], r3
  FFF50E75  06C57301          cmp     2[r7].uw, r3
  FFF50E79  2A4A              bgt.b   loc_FFF50EC3  ; XREF OUT: 0xFFF50EC3:loc_FFF50EC3
  FFF50E7B  5975EC            movu.b  0ECh[r7], r5
  FFF50E7E  7134FF            add     #-1, r3, r4
  FFF50E81  907C              mov.w   r4, 2[r7]
  FFF50E83  6115              cmp     #1, r5
  FFF50E85  211A              bne.b   loc_FFF50E9F  ; XREF OUT: 0xFFF50E9F:loc_FFF50E9F
loc_FFF50E87:
  ; XREF IN: 0xFFF50E9D(Code_Near_Jump)
  FFF50E87  B8F5              movu.w  4[r7], r5
  FFF50E89  6602              mov.l   #0, r2
  FFF50E8B  4B54              add     r5, r4
  FFF50E8D  5F41              movu.w  r4, r1
  FFF50E8F  0590C2FF          bsr.a   sub_FFF4D11F  ; XREF OUT: 0xFFF4D11F:sub_FFF4D11F
  FFF50E93  6101              cmp     #0, r1
  FFF50E95  2123              bne.b   loc_FFF50EB8  ; XREF OUT: 0xFFF50EB8:loc_FFF50EB8
  FFF50E97  B87C              movu.w  2[r7], r4
  FFF50E99  6014              sub     #1, r4
  FFF50E9B  907C              mov.w   r4, 2[r7]
  FFF50E9D  2EEA              bra.b   loc_FFF50E87  ; XREF OUT: 0xFFF50E87:loc_FFF50E87
loc_FFF50E9F:
  ; XREF IN: 0xFFF50E85(Code_Near_Jump)
  FFF50E9F  6125              cmp     #2, r5
  FFF50EA1  11                beq.s   loc_FFF50EAA  ; XREF OUT: 0xFFF50EAA:loc_FFF50EAA
  FFF50EA2  2E16              bra.b   loc_FFF50EB8  ; XREF OUT: 0xFFF50EB8:loc_FFF50EB8
loc_FFF50EA4:
  ; XREF IN: 0xFFF50EB6(Code_Near_Jump)
  FFF50EA4  B87C              movu.w  2[r7], r4
  FFF50EA6  6014              sub     #1, r4
  FFF50EA8  907C              mov.w   r4, 2[r7]
loc_FFF50EAA:
  ; XREF IN: 0xFFF50EA1(Code_Near_Jump)
  FFF50EAA  B8F5              movu.w  4[r7], r5
  FFF50EAC  4B54              add     r5, r4
  FFF50EAE  5F41              movu.w  r4, r1
  FFF50EB0  05D3C3FF          bsr.a   sub_FFF4D283  ; XREF OUT: 0xFFF4D283:sub_FFF4D283
  FFF50EB4  6101              cmp     #0, r1
  FFF50EB6  20EE              beq.b   loc_FFF50EA4  ; XREF OUT: 0xFFF50EA4:loc_FFF50EA4
loc_FFF50EB8:
  ; XREF IN: 0xFFF50E56(Code_Near_Jump), 0xFFF50E95(Code_Near_Jump), 0xFFF50EA2(Code_Near_Jump)
  FFF50EB8  B87A              movu.w  2[r7], r2
  FFF50EBA  FB12680D0000      mov.l   #byte_D68, r1  ; XREF OUT: 0x00000D68:byte_D68
  FFF50EC0  39E80C            bsr.w   sub_FFF51BA8  ; XREF OUT: 0xFFF51BA8:sub_FFF51BA8
loc_FFF50EC3:
  ; XREF IN: 0xFFF50E71(Code_Near_Jump), 0xFFF50E79(Code_Near_Jump)
  FFF50EC3  6106              cmp     #0, r6
  FFF50EC5  200D              beq.b   loc_FFF50ED2  ; XREF OUT: 0xFFF50ED2:loc_FFF50ED2
  FFF50EC7  0508A8FE          bsr.a   loc_FFF3B6CF  ; XREF OUT: 0xFFF3B6CF:loc_FFF3B6CF
  FFF50ECB  053DCFFF          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF50ECF  39C8FC            bsr.w   sub_FFF50B97  ; XREF OUT: 0xFFF50B97:sub_FFF50B97
loc_FFF50ED2:
  ; XREF IN: 0xFFF50EC5(Code_Near_Jump)
  FFF50ED2  3F6702            rtsd    #8, r6-r7
