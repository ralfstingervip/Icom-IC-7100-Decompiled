; ============================================================================
; Function: sub_FFF46A7B
; Address:  0xFFF46A7B - 0xFFF46BE0 (size=357 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF47BD6 (sub_FFF47B13) [Code_Near_Call]
;   <- 0xFFF49BA1 (sub_FFF499A6) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF4470D (sub_FFF4470D) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF19861 (sub_FFF19861) [Code_Near_Call]
;   -> 0xFFF10EC0 (sub_FFF10EC0) [Code_Near_Call]
;   -> 0xFFF118E9 (sub_FFF118E9) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF4A59D (sub_FFF4A59D) [Code_Near_Call]
;   -> 0xFFF4A63D (sub_FFF4A63D) [Code_Near_Jump]
; ============================================================================

sub_FFF46A7B:
  ; XREF IN: 0xFFF47BD6(Code_Near_Call), 0xFFF49BA1(Code_Near_Call)
  FFF46A7B  6E6C              pushm   r6-r12
  FFF46A7D  FB92510B0000      mov.l   #byte_B51, r9  ; XREF OUT: 0x00000B51:byte_B51
  FFF46A83  FB12AA0B0000      mov.l   #byte_BAA, r1  ; XREF OUT: 0x00000BAA:byte_BAA
  FFF46A89  EF92              mov.l   r9, r2
  FFF46A8B  6693              mov.l   #9, r3
  FFF46A8D  7F8F              smovf
  FFF46A8F  FB825A0B0000      mov.l   #byte_B5A, r8  ; XREF OUT: 0x00000B5A:byte_B5A
  FFF46A95  FB12B30B0000      mov.l   #byte_BB3, r1  ; XREF OUT: 0x00000BB3:byte_BB3
  FFF46A9B  EF82              mov.l   r8, r2
  FFF46A9D  66A3              mov.l   #0Ah, r3
  FFF46A9F  7F8F              smovf
  FFF46AA1  FB32BD0B0000      mov.l   #byte_BBD, r3  ; XREF OUT: 0x00000BBD:byte_BBD
  FFF46AA7  FB42640B0000      mov.l   #byte_B64, r4  ; XREF OUT: 0x00000B64:byte_B64
  FFF46AAD  D043              mov.w   [r4], [r3]
  FFF46AAF  FB32BF0B0000      mov.l   #byte_BBF, r3  ; XREF OUT: 0x00000BBF:byte_BBF
  FFF46AB5  FB42660B0000      mov.l   #byte_B66, r4  ; XREF OUT: 0x00000B66:byte_B66
  FFF46ABB  D043              mov.w   [r4], [r3]
  FFF46ABD  FBB2680B0000      mov.l   #byte_B68, r11  ; XREF OUT: 0x00000B68:byte_B68
  FFF46AC3  FBC2A00B0000      mov.l   #byte_BA0, r12  ; XREF OUT: 0x00000BA0:byte_BA0
  FFF46AC9  D4BC11            mov.w   [r11], 22h[r12]
  FFF46ACC  D5BC0112          mov.w   2[r11], 24h[r12]
  FFF46AD0  E5BC010A          mov.l   4[r11], 28h[r12]
  FFF46AD4  FB42F70B0000      mov.l   #byte_BF7, r4  ; XREF OUT: 0x00000BF7:byte_BF7
  FFF46ADA  FBA29B0B0000      mov.l   #byte_B9B, r10  ; XREF OUT: 0x00000B9B:byte_B9B
  FFF46AE0  E0A4              mov.l   [r10], [r4]
  FFF46AE2  FB12A10B0000      mov.l   #byte_BA1, r1  ; XREF OUT: 0x00000BA1:byte_BA1
  FFF46AE8  FB22480B0000      mov.l   #byte_B48, r2  ; XREF OUT: 0x00000B48:byte_B48
  FFF46AEE  6693              mov.l   #9, r3
  FFF46AF0  7F8F              smovf
  FFF46AF2  FB12CC0B0000      mov.l   #byte_BCC, r1  ; XREF OUT: 0x00000BCC:byte_BCC
  FFF46AF8  FB22700B0000      mov.l   #byte_B70, r2  ; XREF OUT: 0x00000B70:byte_B70
  FFF46AFE  75432B            mov.l   #2Bh, r3 ; '+'
  FFF46B01  7F8F              smovf
  FFF46B03  050ADCFF          bsr.a   sub_FFF4470D  ; XREF OUT: 0xFFF4470D:sub_FFF4470D
  FFF46B07  6101              cmp     #0, r1
  FFF46B09  3AC000            beq.w   loc_FFF46BC9  ; XREF OUT: 0xFFF46BC9:loc_FFF46BC9
  FFF46B0C  FB22F3CCF9FF      mov.l   #(aGllGgaRmcGsaVt+1Ch), r2; "          "  ; XREF OUT: 0xFFF9CCF3
  FFF46B12  EF91              mov.l   r9, r1
  FFF46B14  6693              mov.l   #9, r3
  FFF46B16  05E54A03          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF46B1A  6101              cmp     #0, r1
  FFF46B1C  3AAD00            beq.w   loc_FFF46BC9  ; XREF OUT: 0xFFF46BC9:loc_FFF46BC9
  FFF46B1F  FB22F3CCF9FF      mov.l   #(aGllGgaRmcGsaVt+1Ch), r2; "          "  ; XREF OUT: 0xFFF9CCF3
  FFF46B25  EF81              mov.l   r8, r1
  FFF46B27  66A3              mov.l   #0Ah, r3
  FFF46B29  05D24A03          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF46B2D  6101              cmp     #0, r1
  FFF46B2F  3A9A00            beq.w   loc_FFF46BC9  ; XREF OUT: 0xFFF46BC9:loc_FFF46BC9
  FFF46B32  FB72F4E90000      mov.l   #byte_E9F4, r7  ; XREF OUT: 0x0000E9F4:byte_E9F4
  FFF46B38  EF72              mov.l   r7, r2
  FFF46B3A  FB12440C0000      mov.l   #byte_C44, r1  ; XREF OUT: 0x00000C44:byte_C44
  FFF46B40  66C3              mov.l   #0Ch, r3
  FFF46B42  05B94A03          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF46B46  6606              mov.l   #0, r6
  FFF46B48  6101              cmp     #0, r1
  FFF46B4A  13                beq.s   loc_FFF46B4D  ; XREF OUT: 0xFFF46B4D:loc_FFF46B4D
  FFF46B4B  6616              mov.l   #1, r6
loc_FFF46B4D:
  ; XREF IN: 0xFFF46B4A(Code_Near_Jump)
  FFF46B4D  FB12280C0000      mov.l   #byte_C28, r1  ; XREF OUT: 0x00000C28:byte_C28
  FFF46B53  EF92              mov.l   r9, r2
  FFF46B55  6693              mov.l   #9, r3
  FFF46B57  7F8F              smovf
  FFF46B59  FB12310C0000      mov.l   #byte_C31, r1  ; XREF OUT: 0x00000C31:byte_C31
  FFF46B5F  EF82              mov.l   r8, r2
  FFF46B61  66A3              mov.l   #0Ah, r3
  FFF46B63  7F8F              smovf
  FFF46B65  FB423B0C0000      mov.l   #byte_C3B, r4  ; XREF OUT: 0x00000C3B:byte_C3B
  FFF46B6B  E0A4              mov.l   [r10], [r4]
  FFF46B6D  FB42280C0000      mov.l   #byte_C28, r4  ; XREF OUT: 0x00000C28:byte_C28
  FFF46B73  E5B40106          mov.l   4[r11], 18h[r4]
  FFF46B77  FB12440C0000      mov.l   #byte_C44, r1  ; XREF OUT: 0x00000C44:byte_C44
  FFF46B7D  EF72              mov.l   r7, r2
  FFF46B7F  66C3              mov.l   #0Ch, r3
  FFF46B81  7F8F              smovf
  FFF46B83  FB12500C0000      mov.l   #byte_C50, r1  ; XREF OUT: 0x00000C50:byte_C50
  FFF46B89  FB22640C0000      mov.l   #byte_C64, r2  ; XREF OUT: 0x00000C64:byte_C64
  FFF46B8F  754314            mov.l   #14h, r3
  FFF46B92  7F8F              smovf
  FFF46B94  05CD2CFD          bsr.a   sub_FFF19861  ; XREF OUT: 0xFFF19861:sub_FFF19861
  FFF46B98  6101              cmp     #0, r1
  FFF46B9A  212F              bne.b   loc_FFF46BC9  ; XREF OUT: 0xFFF46BC9:loc_FFF46BC9
  FFF46B9C  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF46BA2  59457B            movu.b  7Bh[r4], r5
  FFF46BA5  6105              cmp     #0, r5
  FFF46BA7  2022              beq.b   loc_FFF46BC9  ; XREF OUT: 0xFFF46BC9:loc_FFF46BC9
  FFF46BA9  0517A3FC          bsr.a   sub_FFF10EC0  ; XREF OUT: 0xFFF10EC0:sub_FFF10EC0
  FFF46BAD  75515D            cmp     #5Dh, r1 ; ']'
  FFF46BB0  1A                bne.s   loc_FFF46BBA  ; XREF OUT: 0xFFF46BBA:loc_FFF46BBA
  FFF46BB1  6106              cmp     #0, r6
  FFF46BB3  1F                bne.s   loc_FFF46BBA  ; XREF OUT: 0xFFF46BBA:loc_FFF46BBA
  FFF46BB4  0535ADFC          bsr.a   sub_FFF118E9  ; XREF OUT: 0xFFF118E9:sub_FFF118E9
  FFF46BB8  2E11              bra.b   loc_FFF46BC9  ; XREF OUT: 0xFFF46BC9:loc_FFF46BC9
loc_FFF46BBA:
  ; XREF IN: 0xFFF46BB0(Code_Near_Jump), 0xFFF46BB3(Code_Near_Jump)
  FFF46BBA  FB32F218F1FF      mov.l   #sub_FFF118F2, r3  ; XREF OUT: 0xFFF118F2:sub_FFF118F2
  FFF46BC0  6602              mov.l   #0, r2
  FFF46BC2  75415D            mov.l   #5Dh, r1 ; ']'
  FFF46BC5  05E9A3FC          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
loc_FFF46BC9:
  ; XREF IN: 0xFFF46B09(Code_Near_Jump), 0xFFF46B1C(Code_Near_Jump), 0xFFF46B2F(Code_Near_Jump), 0xFFF46B9A(Code_Near_Jump), 0xFFF46BA7(Code_Near_Jump), 0xFFF46BB8(Code_Near_Jump)
  FFF46BC9  F8C401            mov.b   #1, [r12]
  FFF46BCC  FB12480B0000      mov.l   #byte_B48, r1  ; XREF OUT: 0x00000B48:byte_B48
  FFF46BD2  39CB39            bsr.w   sub_FFF4A59D  ; XREF OUT: 0xFFF4A59D:sub_FFF4A59D
  FFF46BD5  FB12480B0000      mov.l   #byte_B48, r1  ; XREF OUT: 0x00000B48:byte_B48
  FFF46BDB  6F6C              popm    r6-r12
  FFF46BDD  38603A            bra.w   sub_FFF4A63D  ; XREF OUT: 0xFFF4A63D:sub_FFF4A63D
