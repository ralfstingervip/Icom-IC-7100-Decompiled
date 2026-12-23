; ============================================================================
; Function: sub_FFF66E20
; Address:  0xFFF66E20 - 0xFFF66F6B (size=331 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF67745 (sub_FFF6760A) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF66CAF (sub_FFF66CAF) [Code_Near_Call]
;   -> 0xFFF66E0D (sub_FFF66E0D) [Code_Near_Call]
;   -> 0xFFF669EB (sub_FFF669EB) [Code_Near_Call]
;   -> 0xFFF6690C (sub_FFF6690C) [Code_Near_Call]
;   -> 0xFFF13EC8 (sub_FFF13EC8) [Code_Near_Call]
;   -> 0xFFF65FB6 (sub_FFF65FB6) [Code_Near_Call]
;   -> 0xFFF65F59 (sub_FFF65F59) [Code_Near_Call]
; ============================================================================

sub_FFF66E20:
  ; XREF IN: 0xFFF67745(Code_Near_Call)
  FFF66E20  6E69              pushm   r6-r9
  FFF66E22  6606              mov.l   #0, r6
  FFF66E24  FB52D01A0100      mov.l   #byte_11AD0, r5  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF66E2A  5B11              movu.b  r1, r1
  FFF66E2C  EF69              mov.l   r6, r9
  FFF66E2E  EF68              mov.l   r6, r8
  FFF66E30  B05F              movu.b  1[r5], r7
  FFF66E32  6101              cmp     #0, r1
  FFF66E34  2179              bne.b   loc_FFF66EAD  ; XREF OUT: 0xFFF66EAD:loc_FFF66EAD
  FFF66E36  FB42E6DA0000      mov.l   #byte_DAE6, r4  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF66E3C  5845              movu.b  [r4], r5
  FFF66E3E  6105              cmp     #0, r5
  FFF66E40  216D              bne.b   loc_FFF66EAD  ; XREF OUT: 0xFFF66EAD:loc_FFF66EAD
  FFF66E42  FB22D41A0100      mov.l   #byte_11AD4, r2  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF66E48  5825              movu.b  [r2], r5
  FFF66E4A  6105              cmp     #0, r5
  FFF66E4C  2019              beq.b   loc_FFF66E65  ; XREF OUT: 0xFFF66E65:loc_FFF66E65
  FFF66E4E  3961FE            bsr.w   sub_FFF66CAF  ; XREF OUT: 0xFFF66CAF:sub_FFF66CAF
  FFF66E51  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF66E57  5A452E01          movu.b  12Eh[r4], r5
  FFF66E5B  EF16              mov.l   r1, r6
  FFF66E5D  6105              cmp     #0, r5
  FFF66E5F  2117              bne.b   loc_FFF66E76  ; XREF OUT: 0xFFF66E76:loc_FFF66E76
  FFF66E61  6619              mov.l   #1, r9
  FFF66E63  2E13              bra.b   loc_FFF66E76  ; XREF OUT: 0xFFF66E76:loc_FFF66E76
loc_FFF66E65:
  ; XREF IN: 0xFFF66E4C(Code_Near_Jump)
  FFF66E65  FB42D61A0100      mov.l   #byte_11AD6, r4  ; XREF OUT: 0x00011AD6:byte_11AD6
  FFF66E6B  5845              movu.b  [r4], r5
  FFF66E6D  6105              cmp     #0, r5
  FFF66E6F  202C              beq.b   loc_FFF66E9B  ; XREF OUT: 0xFFF66E9B:loc_FFF66E9B
  FFF66E71  399CFF            bsr.w   sub_FFF66E0D  ; XREF OUT: 0xFFF66E0D:sub_FFF66E0D
  FFF66E74  EF16              mov.l   r1, r6
loc_FFF66E76:
  ; XREF IN: 0xFFF66E5F(Code_Near_Jump), 0xFFF66E63(Code_Near_Jump)
  FFF66E76  FBF21B1C0100      mov.l   #byte_11C1B, r15  ; XREF OUT: 0x00011C1B:byte_11C1B
  FFF66E7C  58F3              movu.b  [r15], r3
  FFF66E7E  6103              cmp     #0, r3
  FFF66E80  2037              beq.b   loc_FFF66EB7  ; XREF OUT: 0xFFF66EB7:loc_FFF66EB7
  FFF66E82  FB22D41A0100      mov.l   #byte_11AD4, r2  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF66E88  5825              movu.b  [r2], r5
  FFF66E8A  FB42D71A0100      mov.l   #byte_11AD7, r4  ; XREF OUT: 0x00011AD7:byte_11AD7
  FFF66E90  F84401            mov.b   #1, [r4]
  FFF66E93  6105              cmp     #0, r5
  FFF66E95  2122              bne.b   loc_FFF66EB7  ; XREF OUT: 0xFFF66EB7:loc_FFF66EB7
  FFF66E97  6618              mov.l   #1, r8
  FFF66E99  2E1E              bra.b   loc_FFF66EB7  ; XREF OUT: 0xFFF66EB7:loc_FFF66EB7
loc_FFF66E9B:
  ; XREF IN: 0xFFF66E6F(Code_Near_Jump)
  FFF66E9B  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF66EA1  B94D              movu.w  0Ah[r4], r5
  FFF66EA3  755538            cmp     #38h, r5 ; '8'
  FFF66EA6  15                beq.s   loc_FFF66EAB  ; XREF OUT: 0xFFF66EAB:loc_FFF66EAB
  FFF66EA7  75553C            cmp     #3Ch, r5 ; '<'
  FFF66EAA  1B                bne.s   loc_FFF66EAD  ; XREF OUT: 0xFFF66EAD:loc_FFF66EAD
loc_FFF66EAB:
  ; XREF IN: 0xFFF66EA6(Code_Near_Jump)
  FFF66EAB  6626              mov.l   #2, r6
loc_FFF66EAD:
  ; XREF IN: 0xFFF66E34(Code_Near_Jump), 0xFFF66E40(Code_Near_Jump), 0xFFF66EAA(Code_Near_Jump)
  FFF66EAD  6603              mov.l   #0, r3
  FFF66EAF  FBF21B1C0100      mov.l   #byte_11C1B, r15  ; XREF OUT: 0x00011C1B:byte_11C1B
  FFF66EB5  C3F3              mov.b   r3, [r15]
loc_FFF66EB7:
  ; XREF IN: 0xFFF66E80(Code_Near_Jump), 0xFFF66E95(Code_Near_Jump), 0xFFF66E99(Code_Near_Jump)
  FFF66EB7  FB22D01A0100      mov.l   #byte_11AD0, r2  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF66EBD  452701            cmp     1[r2], r7
  FFF66EC0  1D                bne.s   loc_FFF66EC5  ; XREF OUT: 0xFFF66EC5:loc_FFF66EC5
  FFF66EC1  6103              cmp     #0, r3
  FFF66EC3  2115              bne.b   loc_FFF66ED8  ; XREF OUT: 0xFFF66ED8:loc_FFF66ED8
loc_FFF66EC5:
  ; XREF IN: 0xFFF66EC0(Code_Near_Jump)
  FFF66EC5  EF71              mov.l   r7, r1
  FFF66EC7  3924FB            bsr.w   sub_FFF669EB  ; XREF OUT: 0xFFF669EB:sub_FFF669EB
  FFF66ECA  6101              cmp     #0, r1
  FFF66ECC  200C              beq.b   loc_FFF66ED8  ; XREF OUT: 0xFFF66ED8:loc_FFF66ED8
  FFF66ECE  B095              movu.b  2[r1], r5
  FFF66ED0  6105              cmp     #0, r5
  FFF66ED2  1E                bne.s   loc_FFF66ED8  ; XREF OUT: 0xFFF66ED8:loc_FFF66ED8
  FFF66ED3  EF71              mov.l   r7, r1
  FFF66ED5  3937FA            bsr.w   sub_FFF6690C  ; XREF OUT: 0xFFF6690C:sub_FFF6690C
loc_FFF66ED8:
  ; XREF IN: 0xFFF66EC3(Code_Near_Jump), 0xFFF66ECC(Code_Near_Jump), 0xFFF66ED2(Code_Near_Jump)
  FFF66ED8  6108              cmp     #0, r8
  FFF66EDA  2071              beq.b   loc_FFF66F4B  ; XREF OUT: 0xFFF66F4B:loc_FFF66F4B
  FFF66EDC  05ECCFFA          bsr.a   sub_FFF13EC8  ; XREF OUT: 0xFFF13EC8:sub_FFF13EC8
  FFF66EE0  FB22801E0000      mov.l   #byte_1E80, r2  ; XREF OUT: 0x00001E80:byte_1E80
  FFF66EE6  B9A3              movu.w  0Ch[r2], r3
  FFF66EE8  4731              cmp     r3, r1
  FFF66EEA  2061              beq.b   loc_FFF66F4B  ; XREF OUT: 0xFFF66F4B:loc_FFF66F4B
  FFF66EEC  FF0531            sub     r3, r1, r5
  FFF66EEF  4731              cmp     r3, r1
  FFF66EF1  2A0C              bgt.b   loc_FFF66EFD  ; XREF OUT: 0xFFF66EFD:loc_FFF66EFD
  FFF66EF3  FB4E000001        mov.l   #byte_10000, r4  ; XREF OUT: 0x00010000:byte_10000
  FFF66EF8  FF0534            sub     r3, r4, r5
  FFF66EFB  4B15              add     r1, r5
loc_FFF66EFD:
  ; XREF IN: 0xFFF66EF1(Code_Near_Jump)
  FFF66EFD  A82B              mov.l   4[r2], r3
  FFF66EFF  91A1              mov.w   r1, 0Ch[r2]
  FFF66F01  4B53              add     r5, r3
  FFF66F03  A02B              mov.l   r3, 4[r2]
  FFF66F05  6105              cmp     #0, r5
  FFF66F07  11                beq.s   loc_FFF66F10  ; XREF OUT: 0xFFF66F10:loc_FFF66F10
  FFF66F08  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF66F0E  F054              bset    #4, [r5].b
loc_FFF66F10:
  ; XREF IN: 0xFFF66F07(Code_Near_Jump)
  FFF66F10  FB42D61A0100      mov.l   #byte_11AD6, r4  ; XREF OUT: 0x00011AD6:byte_11AD6
  FFF66F16  5845              movu.b  [r4], r5
  FFF66F18  6105              cmp     #0, r5
  FFF66F1A  2031              beq.b   loc_FFF66F4B  ; XREF OUT: 0xFFF66F4B:loc_FFF66F4B
  FFF66F1C  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF66F22  B94D              movu.w  0Ah[r4], r5
  FFF66F24  75553C            cmp     #3Ch, r5 ; '<'
  FFF66F27  1C                bne.s   loc_FFF66F2B  ; XREF OUT: 0xFFF66F2B:loc_FFF66F2B
  FFF66F28  6615              mov.l   #1, r5
  FFF66F2A  0B                bra.s   loc_FFF66F2D  ; XREF OUT: 0xFFF66F2D:loc_FFF66F2D
loc_FFF66F2B:
  ; XREF IN: 0xFFF66F27(Code_Near_Jump)
  FFF66F2B  6625              mov.l   #2, r5
loc_FFF66F2D:
  ; XREF IN: 0xFFF66F2A(Code_Near_Jump)
  FFF66F2D  6115              cmp     #1, r5
  FFF66F2F  19                bne.s   loc_FFF66F38  ; XREF OUT: 0xFFF66F38:loc_FFF66F38
  FFF66F30  7603E803          cmp     #3E8h, r3
  FFF66F34  240A              bgtu.b  loc_FFF66F3E  ; XREF OUT: 0xFFF66F3E:loc_FFF66F3E
  FFF66F36  2E15              bra.b   loc_FFF66F4B  ; XREF OUT: 0xFFF66F4B:loc_FFF66F4B
loc_FFF66F38:
  ; XREF IN: 0xFFF66F2F(Code_Near_Jump)
  FFF66F38  76032823          cmp     #2328h, r3
  FFF66F3C  250F              bleu.b  loc_FFF66F4B  ; XREF OUT: 0xFFF66F4B:loc_FFF66F4B
loc_FFF66F3E:
  ; XREF IN: 0xFFF66F34(Code_Near_Jump)
  FFF66F3E  3978F0            bsr.w   sub_FFF65FB6  ; XREF OUT: 0xFFF65FB6:sub_FFF65FB6
  FFF66F41  6606              mov.l   #0, r6
  FFF66F43  FBF21B1C0100      mov.l   #byte_11C1B, r15  ; XREF OUT: 0x00011C1B:byte_11C1B
  FFF66F49  C3F6              mov.b   r6, [r15]
loc_FFF66F4B:
  ; XREF IN: 0xFFF66EDA(Code_Near_Jump), 0xFFF66EEA(Code_Near_Jump), 0xFFF66F1A(Code_Near_Jump), 0xFFF66F36(Code_Near_Jump), 0xFFF66F3C(Code_Near_Jump)
  FFF66F4B  EF61              mov.l   r6, r1
  FFF66F4D  EF93              mov.l   r9, r3
  FFF66F4F  EF82              mov.l   r8, r2
  FFF66F51  3908F0            bsr.w   sub_FFF65F59  ; XREF OUT: 0xFFF65F59:sub_FFF65F59
  FFF66F54  FB32F11A0100      mov.l   #byte_11AF1, r3  ; XREF OUT: 0x00011AF1:byte_11AF1
  FFF66F5A  4436              cmp     [r3], r6
  FFF66F5C  200C              beq.b   loc_FFF66F68  ; XREF OUT: 0xFFF66F68:loc_FFF66F68
  FFF66F5E  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF66F64  F056              bset    #6, [r5].b
  FFF66F66  C336              mov.b   r6, [r3]
loc_FFF66F68:
  ; XREF IN: 0xFFF66F5C(Code_Near_Jump)
  FFF66F68  3F6904            rtsd    #10h, r6-r9
