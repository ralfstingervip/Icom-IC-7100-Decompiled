; ============================================================================
; Function: sub_FFF19D6B
; Address:  0xFFF19D6B - 0xFFF19FF7 (size=652 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1A1BF (sub_FFF19FF7) [Code_Near_Call]
;   <- 0xFFF1A1E7 (sub_FFF19FF7) [Code_Near_Call]
; ============================================================================

sub_FFF19D6B:
  ; XREF IN: 0xFFF1A1BF(Code_Near_Call), 0xFFF1A1E7(Code_Near_Call)
  FFF19D6B  7701535F06        cmp     #65F53h, r1
  FFF19D70  2A05              bgt.b   loc_FFF19D75  ; XREF OUT: 0xFFF19D75:loc_FFF19D75
  FFF19D72  385A01            bra.w   loc_FFF19ECC  ; XREF OUT: 0xFFF19ECC:loc_FFF19ECC
loc_FFF19D75:
  ; XREF IN: 0xFFF19D70(Code_Near_Jump)
  FFF19D75  770128F707        cmp     #7F728h, r1
  FFF19D7A  2A08              bgt.b   loc_FFF19D82  ; XREF OUT: 0xFFF19D82:loc_FFF19D82
  FFF19D7C  754183            mov.l   #-7Dh, r1
  FFF19D7F  387702            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19D82:
  ; XREF IN: 0xFFF19D7A(Code_Near_Jump)
  FFF19D82  7701F2F409        cmp     #9F4F2h, r1
  FFF19D87  2A08              bgt.b   loc_FFF19D8F  ; XREF OUT: 0xFFF19D8F:loc_FFF19D8F
  FFF19D89  754188            mov.l   #-78h, r1
  FFF19D8C  386A02            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19D8F:
  ; XREF IN: 0xFFF19D87(Code_Near_Jump)
  FFF19D8F  77012F720C        cmp     #0C722Fh, r1
  FFF19D94  2A08              bgt.b   loc_FFF19D9C  ; XREF OUT: 0xFFF19D9C:loc_FFF19D9C
  FFF19D96  75418D            mov.l   #-73h, r1
  FFF19D99  385D02            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19D9C:
  ; XREF IN: 0xFFF19D94(Code_Near_Jump)
  FFF19D9C  7701BB8E0F        cmp     #0F8EBBh, r1
  FFF19DA1  2A08              bgt.b   loc_FFF19DA9  ; XREF OUT: 0xFFF19DA9:loc_FFF19DA9
  FFF19DA3  754192            mov.l   #-6Eh, r1
  FFF19DA6  385002            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19DA9:
  ; XREF IN: 0xFFF19DA1(Code_Near_Jump)
  FFF19DA9  77016A7213        cmp     #13726Ah, r1
  FFF19DAE  2A08              bgt.b   loc_FFF19DB6  ; XREF OUT: 0xFFF19DB6:loc_FFF19DB6
  FFF19DB0  754197            mov.l   #-69h, r1
  FFF19DB3  384302            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19DB6:
  ; XREF IN: 0xFFF19DAE(Code_Near_Jump)
  FFF19DB6  7701044F18        cmp     #184F04h, r1
  FFF19DBB  2A08              bgt.b   loc_FFF19DC3  ; XREF OUT: 0xFFF19DC3:loc_FFF19DC3
  FFF19DBD  75419C            mov.l   #-64h, r1
  FFF19DC0  383602            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19DC3:
  ; XREF IN: 0xFFF19DBB(Code_Near_Jump)
  FFF19DC3  7701C5621E        cmp     #1E62C5h, r1
  FFF19DC8  2A08              bgt.b   loc_FFF19DD0  ; XREF OUT: 0xFFF19DD0:loc_FFF19DD0
  FFF19DCA  7541A1            mov.l   #-5Fh, r1
  FFF19DCD  382902            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19DD0:
  ; XREF IN: 0xFFF19DC8(Code_Near_Jump)
  FFF19DD0  770176FB25        cmp     #25FB76h, r1
  FFF19DD5  2A08              bgt.b   loc_FFF19DDD  ; XREF OUT: 0xFFF19DDD:loc_FFF19DDD
  FFF19DD7  7541A6            mov.l   #-5Ah, r1
  FFF19DDA  381C02            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19DDD:
  ; XREF IN: 0xFFF19DD5(Code_Near_Jump)
  FFF19DDD  7701547A2F        cmp     #2F7A54h, r1
  FFF19DE2  2A08              bgt.b   loc_FFF19DEA  ; XREF OUT: 0xFFF19DEA:loc_FFF19DEA
  FFF19DE4  7541AB            mov.l   #-55h, r1
  FFF19DE7  380F02            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19DEA:
  ; XREF IN: 0xFFF19DE2(Code_Near_Jump)
  FFF19DEA  7701E9583B        cmp     #3B58E9h, r1
  FFF19DEF  2A08              bgt.b   loc_FFF19DF7  ; XREF OUT: 0xFFF19DF7:loc_FFF19DF7
  FFF19DF1  7541B0            mov.l   #-50h, r1
  FFF19DF4  380202            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19DF7:
  ; XREF IN: 0xFFF19DEF(Code_Near_Jump)
  FFF19DF7  7701232F4A        cmp     #4A2F23h, r1
  FFF19DFC  2A08              bgt.b   loc_FFF19E04  ; XREF OUT: 0xFFF19E04:loc_FFF19E04
  FFF19DFE  7541B5            mov.l   #-4Bh, r1
  FFF19E01  38F501            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19E04:
  ; XREF IN: 0xFFF19DFC(Code_Near_Jump)
  FFF19E04  7701EBBA5C        cmp     #5CBAEBh, r1
  FFF19E09  2A08              bgt.b   loc_FFF19E11  ; XREF OUT: 0xFFF19E11:loc_FFF19E11
  FFF19E0B  7541BA            mov.l   #-46h, r1
  FFF19E0E  38E801            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19E11:
  ; XREF IN: 0xFFF19E09(Code_Near_Jump)
  FFF19E11  7701A6E973        cmp     #73E9A6h, r1
  FFF19E16  2A08              bgt.b   loc_FFF19E1E  ; XREF OUT: 0xFFF19E1E:loc_FFF19E1E
  FFF19E18  7541C0            mov.l   #-40h, r1
  FFF19E1B  38DB01            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19E1E:
  ; XREF IN: 0xFFF19E16(Code_Near_Jump)
  FFF19E1E  740110E49000      cmp     #90E410h, r1
  FFF19E24  2A08              bgt.b   loc_FFF19E2C  ; XREF OUT: 0xFFF19E2C:loc_FFF19E2C
  FFF19E26  7541C5            mov.l   #-3Bh, r1
  FFF19E29  38CD01            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19E2C:
  ; XREF IN: 0xFFF19E24(Code_Near_Jump)
  FFF19E2C  7401141DB500      cmp     #0B51D14h, r1
  FFF19E32  2A08              bgt.b   loc_FFF19E3A  ; XREF OUT: 0xFFF19E3A:loc_FFF19E3A
  FFF19E34  7541CA            mov.l   #-36h, r1
  FFF19E37  38BF01            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19E3A:
  ; XREF IN: 0xFFF19E32(Code_Near_Jump)
  FFF19E3A  74015964E200      cmp     #0E26459h, r1
  FFF19E40  2A08              bgt.b   loc_FFF19E48  ; XREF OUT: 0xFFF19E48:loc_FFF19E48
  FFF19E42  7541CF            mov.l   #-31h, r1
  FFF19E45  38B101            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19E48:
  ; XREF IN: 0xFFF19E40(Code_Near_Jump)
  FFF19E48  74016FFD1A01      cmp     #11AFD6Fh, r1
  FFF19E4E  2A08              bgt.b   loc_FFF19E56  ; XREF OUT: 0xFFF19E56:loc_FFF19E56
  FFF19E50  7541D4            mov.l   #-2Ch, r1
  FFF19E53  38A301            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19E56:
  ; XREF IN: 0xFFF19E4E(Code_Near_Jump)
  FFF19E56  7401CABC6101      cmp     #161BCCAh, r1
  FFF19E5C  2A08              bgt.b   loc_FFF19E64  ; XREF OUT: 0xFFF19E64:loc_FFF19E64
  FFF19E5E  7541D9            mov.l   #-27h, r1
  FFF19E61  389501            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19E64:
  ; XREF IN: 0xFFF19E5C(Code_Near_Jump)
  FFF19E64  7401FD2BBA01      cmp     #1BA2BFDh, r1
  FFF19E6A  2A08              bgt.b   loc_FFF19E72  ; XREF OUT: 0xFFF19E72:loc_FFF19E72
  FFF19E6C  7541DE            mov.l   #-22h, r1
  FFF19E6F  388701            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19E72:
  ; XREF IN: 0xFFF19E6A(Code_Near_Jump)
  FFF19E72  7401FCB62802      cmp     #228B6FCh, r1
  FFF19E78  2A08              bgt.b   loc_FFF19E80  ; XREF OUT: 0xFFF19E80:loc_FFF19E80
  FFF19E7A  7541E3            mov.l   #-1Dh, r1
  FFF19E7D  387901            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19E80:
  ; XREF IN: 0xFFF19E78(Code_Near_Jump)
  FFF19E80  7401BBE4B202      cmp     #2B2E4BBh, r1
  FFF19E86  2A08              bgt.b   loc_FFF19E8E  ; XREF OUT: 0xFFF19E8E:loc_FFF19E8E
  FFF19E88  7541E8            mov.l   #-18h, r1
  FFF19E8B  386B01            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19E8E:
  ; XREF IN: 0xFFF19E86(Code_Near_Jump)
  FFF19E8E  7401EA9D5F03      cmp     #35F9DEAh, r1
  FFF19E94  2A08              bgt.b   loc_FFF19E9C  ; XREF OUT: 0xFFF19E9C:loc_FFF19E9C
  FFF19E96  7541ED            mov.l   #-13h, r1
  FFF19E99  385D01            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19E9C:
  ; XREF IN: 0xFFF19E94(Code_Near_Jump)
  FFF19E9C  740165853704      cmp     #4378565h, r1
  FFF19EA2  2A08              bgt.b   loc_FFF19EAA  ; XREF OUT: 0xFFF19EAA:loc_FFF19EAA
  FFF19EA4  7541F2            mov.l   #-0Eh, r1
  FFF19EA7  384F01            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19EAA:
  ; XREF IN: 0xFFF19EA2(Code_Near_Jump)
  FFF19EAA  7401BE664505      cmp     #54566BEh, r1
  FFF19EB0  2A08              bgt.b   loc_FFF19EB8  ; XREF OUT: 0xFFF19EB8:loc_FFF19EB8
  FFF19EB2  7541F7            mov.l   #-9, r1
  FFF19EB5  384101            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19EB8:
  ; XREF IN: 0xFFF19EB0(Code_Near_Jump)
  FFF19EB8  74016EC09606      cmp     #696C06Eh, r1
  FFF19EBE  2A08              bgt.b   loc_FFF19EC6  ; XREF OUT: 0xFFF19EC6:loc_FFF19EC6
  FFF19EC0  7541FC            mov.l   #-4, r1
  FFF19EC3  383301            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19EC6:
  ; XREF IN: 0xFFF19EBE(Code_Near_Jump)
  FFF19EC6  7541FF            mov.l   #-1, r1
  FFF19EC9  382D01            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19ECC:
  ; XREF IN: 0xFFF19D72(Code_Near_Jump)
  FFF19ECC  76012A06          cmp     #62Ah, r1
  FFF19ED0  2A07              bgt.b   loc_FFF19ED7  ; XREF OUT: 0xFFF19ED7:loc_FFF19ED7
  FFF19ED2  6601              mov.l   #0, r1
  FFF19ED4  382201            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19ED7:
  ; XREF IN: 0xFFF19ED0(Code_Near_Jump)
  FFF19ED7  7601B407          cmp     #7B4h, r1
  FFF19EDB  2A07              bgt.b   loc_FFF19EE2  ; XREF OUT: 0xFFF19EE2:loc_FFF19EE2
  FFF19EDD  6651              mov.l   #5, r1
  FFF19EDF  381701            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19EE2:
  ; XREF IN: 0xFFF19EDB(Code_Near_Jump)
  FFF19EE2  7601A109          cmp     #9A1h, r1
  FFF19EE6  2A07              bgt.b   loc_FFF19EED  ; XREF OUT: 0xFFF19EED:loc_FFF19EED
  FFF19EE8  66A1              mov.l   #0Ah, r1
  FFF19EEA  380C01            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19EED:
  ; XREF IN: 0xFFF19EE6(Code_Near_Jump)
  FFF19EED  7601090C          cmp     #0C09h, r1
  FFF19EF1  2A07              bgt.b   loc_FFF19EF8  ; XREF OUT: 0xFFF19EF8:loc_FFF19EF8
  FFF19EF3  66F1              mov.l   #0Fh, r1
  FFF19EF5  380101            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19EF8:
  ; XREF IN: 0xFFF19EF1(Code_Near_Jump)
  FFF19EF8  76010C0F          cmp     #0F0Ch, r1
  FFF19EFC  2A08              bgt.b   loc_FFF19F04  ; XREF OUT: 0xFFF19F04:loc_FFF19F04
  FFF19EFE  754114            mov.l   #14h, r1
  FFF19F01  38F500            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19F04:
  ; XREF IN: 0xFFF19EFC(Code_Near_Jump)
  FFF19F04  7601CF12          cmp     #12CFh, r1
  FFF19F08  2A08              bgt.b   loc_FFF19F10  ; XREF OUT: 0xFFF19F10:loc_FFF19F10
  FFF19F0A  754119            mov.l   #19h, r1
  FFF19F0D  38E900            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19F10:
  ; XREF IN: 0xFFF19F08(Code_Near_Jump)
  FFF19F10  76018317          cmp     #1783h, r1
  FFF19F14  2A08              bgt.b   loc_FFF19F1C  ; XREF OUT: 0xFFF19F1C:loc_FFF19F1C
  FFF19F16  75411E            mov.l   #1Eh, r1
  FFF19F19  38DD00            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19F1C:
  ; XREF IN: 0xFFF19F14(Code_Near_Jump)
  FFF19F1C  7601631D          cmp     #1D63h, r1
  FFF19F20  2A08              bgt.b   loc_FFF19F28  ; XREF OUT: 0xFFF19F28:loc_FFF19F28
  FFF19F22  754123            mov.l   #23h, r1 ; '#'
  FFF19F25  38D100            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19F28:
  ; XREF IN: 0xFFF19F20(Code_Near_Jump)
  FFF19F28  7601BC24          cmp     #24BCh, r1
  FFF19F2C  2A08              bgt.b   loc_FFF19F34  ; XREF OUT: 0xFFF19F34:loc_FFF19F34
  FFF19F2E  754128            mov.l   #28h, r1 ; '('
  FFF19F31  38C500            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19F34:
  ; XREF IN: 0xFFF19F2C(Code_Near_Jump)
  FFF19F34  7601EB2D          cmp     #2DEBh, r1
  FFF19F38  2A08              bgt.b   loc_FFF19F40  ; XREF OUT: 0xFFF19F40:loc_FFF19F40
  FFF19F3A  75412D            mov.l   #2Dh, r1 ; '-'
  FFF19F3D  38B900            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19F40:
  ; XREF IN: 0xFFF19F38(Code_Near_Jump)
  FFF19F40  76016639          cmp     #3966h, r1
  FFF19F44  2A08              bgt.b   loc_FFF19F4C  ; XREF OUT: 0xFFF19F4C:loc_FFF19F4C
  FFF19F46  754132            mov.l   #32h, r1 ; '2'
  FFF19F49  38AD00            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19F4C:
  ; XREF IN: 0xFFF19F44(Code_Near_Jump)
  FFF19F4C  7601BF47          cmp     #47BFh, r1
  FFF19F50  2A08              bgt.b   loc_FFF19F58  ; XREF OUT: 0xFFF19F58:loc_FFF19F58
  FFF19F52  754137            mov.l   #37h, r1 ; '7'
  FFF19F55  38A100            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19F58:
  ; XREF IN: 0xFFF19F50(Code_Near_Jump)
  FFF19F58  7601AF59          cmp     #59AFh, r1
  FFF19F5C  2A08              bgt.b   loc_FFF19F64  ; XREF OUT: 0xFFF19F64:loc_FFF19F64
  FFF19F5E  75413C            mov.l   #3Ch, r1 ; '<'
  FFF19F61  389500            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19F64:
  ; XREF IN: 0xFFF19F5C(Code_Near_Jump)
  FFF19F64  76011B70          cmp     #701Bh, r1
  FFF19F68  2A08              bgt.b   loc_FFF19F70  ; XREF OUT: 0xFFF19F70:loc_FFF19F70
  FFF19F6A  754141            mov.l   #41h, r1 ; 'A'
  FFF19F6D  388900            bra.w   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19F70:
  ; XREF IN: 0xFFF19F68(Code_Near_Jump)
  FFF19F70  7701218C00        cmp     #8C21h, r1
  FFF19F75  2A07              bgt.b   loc_FFF19F7C  ; XREF OUT: 0xFFF19F7C:loc_FFF19F7C
  FFF19F77  754147            mov.l   #47h, r1 ; 'G'
  FFF19F7A  2E7C              bra.b   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19F7C:
  ; XREF IN: 0xFFF19F75(Code_Near_Jump)
  FFF19F7C  77012AAF00        cmp     #0AF2Ah, r1
  FFF19F81  2A07              bgt.b   loc_FFF19F88  ; XREF OUT: 0xFFF19F88:loc_FFF19F88
  FFF19F83  75414C            mov.l   #4Ch, r1 ; 'L'
  FFF19F86  2E70              bra.b   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19F88:
  ; XREF IN: 0xFFF19F81(Code_Near_Jump)
  FFF19F88  7701F4DA00        cmp     #0DAF4h, r1
  FFF19F8D  2A07              bgt.b   loc_FFF19F94  ; XREF OUT: 0xFFF19F94:loc_FFF19F94
  FFF19F8F  754151            mov.l   #51h, r1 ; 'Q'
  FFF19F92  2E64              bra.b   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19F94:
  ; XREF IN: 0xFFF19F8D(Code_Near_Jump)
  FFF19F94  7701B11101        cmp     #111B1h, r1
  FFF19F99  2A07              bgt.b   loc_FFF19FA0  ; XREF OUT: 0xFFF19FA0:loc_FFF19FA0
  FFF19F9B  754156            mov.l   #56h, r1 ; 'V'
  FFF19F9E  2E58              bra.b   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19FA0:
  ; XREF IN: 0xFFF19F99(Code_Near_Jump)
  FFF19FA0  77011D5601        cmp     #1561Dh, r1
  FFF19FA5  2A07              bgt.b   loc_FFF19FAC  ; XREF OUT: 0xFFF19FAC:loc_FFF19FAC
  FFF19FA7  75415B            mov.l   #5Bh, r1 ; '['
  FFF19FAA  2E4C              bra.b   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19FAC:
  ; XREF IN: 0xFFF19FA5(Code_Near_Jump)
  FFF19FAC  7701A4AB01        cmp     #1ABA4h, r1
  FFF19FB1  2A07              bgt.b   loc_FFF19FB8  ; XREF OUT: 0xFFF19FB8:loc_FFF19FB8
  FFF19FB3  754160            mov.l   #60h, r1 ; '`'
  FFF19FB6  2E40              bra.b   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19FB8:
  ; XREF IN: 0xFFF19FB1(Code_Near_Jump)
  FFF19FB8  77018E1602        cmp     #2168Eh, r1
  FFF19FBD  2A07              bgt.b   loc_FFF19FC4  ; XREF OUT: 0xFFF19FC4:loc_FFF19FC4
  FFF19FBF  754165            mov.l   #65h, r1 ; 'e'
  FFF19FC2  2E34              bra.b   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19FC4:
  ; XREF IN: 0xFFF19FBD(Code_Near_Jump)
  FFF19FC4  7701319C02        cmp     #29C31h, r1
  FFF19FC9  2A07              bgt.b   loc_FFF19FD0  ; XREF OUT: 0xFFF19FD0:loc_FFF19FD0
  FFF19FCB  75416A            mov.l   #6Ah, r1 ; 'j'
  FFF19FCE  2E28              bra.b   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19FD0:
  ; XREF IN: 0xFFF19FC9(Code_Near_Jump)
  FFF19FD0  77013D4303        cmp     #3433Dh, r1
  FFF19FD5  2A07              bgt.b   loc_FFF19FDC  ; XREF OUT: 0xFFF19FDC:loc_FFF19FDC
  FFF19FD7  75416F            mov.l   #6Fh, r1 ; 'o'
  FFF19FDA  2E1C              bra.b   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19FDC:
  ; XREF IN: 0xFFF19FD5(Code_Near_Jump)
  FFF19FDC  77010C1404        cmp     #4140Ch, r1
  FFF19FE1  2A07              bgt.b   loc_FFF19FE8  ; XREF OUT: 0xFFF19FE8:loc_FFF19FE8
  FFF19FE3  754174            mov.l   #74h, r1 ; 't'
  FFF19FE6  2E10              bra.b   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19FE8:
  ; XREF IN: 0xFFF19FE1(Code_Near_Jump)
  FFF19FE8  7701101905        cmp     #51910h, r1
  FFF19FED  2A06              bgt.b   loc_FFF19FF3  ; XREF OUT: 0xFFF19FF3:loc_FFF19FF3
  FFF19FEF  754179            mov.l   #79h, r1 ; 'y'
  FFF19FF2  0C                bra.s   loc_FFF19FF6  ; XREF OUT: 0xFFF19FF6:loc_FFF19FF6
loc_FFF19FF3:
  ; XREF IN: 0xFFF19FED(Code_Near_Jump)
  FFF19FF3  75417E            mov.l   #7Eh, r1 ; '~'
loc_FFF19FF6:
  ; XREF IN: 0xFFF19D7F(Code_Near_Jump), 0xFFF19D8C(Code_Near_Jump), 0xFFF19D99(Code_Near_Jump), 0xFFF19DA6(Code_Near_Jump), 0xFFF19DB3(Code_Near_Jump), 0xFFF19DC0(Code_Near_Jump), 0xFFF19DCD(Code_Near_Jump), 0xFFF19DDA(Code_Near_Jump), ... (+43)
  FFF19FF6  02                rts
