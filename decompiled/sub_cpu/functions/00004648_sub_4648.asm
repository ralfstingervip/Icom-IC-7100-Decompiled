; ============================================================================
; Function: sub_4648
; Address:  0x00004648 - 0x000048C0 (size=632 bytes, chunks=1)
; Callers (1):
;   <- 0x00004994 (sub_4982) [Code_Near_Call]
; Callees (1):
;   -> 0x000041D8 (sub_41D8) [Code_Near_Call]
; ============================================================================

sub_4648:
  ; XREF IN: 0x00004994(Code_Near_Call)
  00004648  01106DF2          stm.l   er2-er3, @-sp
  0000464C  6A08E284          mov.b   @0xFFFFE284:16, r0l  ; XREF OUT: 0xFFFFE284
  00004650  6A09E26B          mov.b   @0xFFFFE26B:16, r1l  ; XREF OUT: 0xFFFFE26B
  00004654  A804              cmp.b   #4, r0l
  00004656  58500260          bcs     def_4688:16; jumptable 00004688 default case  ; XREF OUT: 0x000048BA:def_4688
  0000465A  A90F              cmp.b   #0xF, r1l
  0000465C  5820025A          bhi     def_4688:16; jumptable 00004688 default case  ; XREF OUT: 0x000048BA:def_4688
  00004660  88FD              add.b   #0xFD, r0l
  00004662  0C8A              mov.b   r0l, r2l
  00004664  1822              sub.b   r2h, r2h
  00004666  0C98              mov.b   r1l, r0l
  00004668  1750              extu.w  r0
  0000466A  0D0A              mov.w   r0, e2
  0000466C  7920000F          cmp.w   #0xF, r0; switch 16 cases
  00004670  58200246          bhi     def_4688:16; jumptable 00004688 default case  ; XREF OUT: 0x000048BA:def_4688
  00004674  1770              extu.l  er0
  00004676  0A80              add.l   er0, er0
  00004678  78006B2000006234  mov.w   @(jpt_4688:32,er0), r0  ; XREF OUT: 0x00006234:jpt_4688
  00004680  1770              extu.l  er0
  00004682  7A100000468A      add.l   #loc_468A, er0; jumptable 00004688 case 0  ; XREF OUT: 0x0000468A:loc_468A
  00004688  5900              jmp     @er0; switch jump  ; XREF OUT: 0x0000468A:loc_468A, 0x000046A8:loc_46A8, 0x000046C4:loc_46C4, 0x000046E0:loc_46E0
loc_468A:
  ; XREF IN: 0x00004688(Code_Near_Jump), 0x00004682(Data_Offset), 0x00006234(Data_Offset)
  0000468A  79010002          mov.w   #2, r1; jumptable 00004688 case 0
  0000468E  19A1              sub.w   e2, r1
  00004690  17F1              exts.l  er1
  00004692  6E18E26A          mov.b   @(-0x1D96:16,er1), r0l
  00004696  E80F              and.b   #0xF, r0l
  00004698  6A88E142          mov.b   r0l, @0xFFFFE142:16  ; XREF OUT: 0xFFFFE142
  0000469C  6A18E1D77070      bset    #7, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  000046A2  1A0A              dec.b   r2l
  000046A4  58700212          beq     def_4688:16; jumptable 00004688 default case  ; XREF OUT: 0x000048BA:def_4688
loc_46A8:
  ; XREF IN: 0x00004688(Code_Near_Jump), 0x00006234(Data_Offset)
  000046A8  79010003          mov.w   #3, r1; jumptable 00004688 case 1
  000046AC  19A1              sub.w   e2, r1
  000046AE  17F1              exts.l  er1
  000046B0  6E18E26A          mov.b   @(-0x1D96:16,er1), r0l
  000046B4  6A88E143          mov.b   r0l, @0xFFFFE143:16  ; XREF OUT: 0xFFFFE143
  000046B8  6A18E1D77070      bset    #7, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  000046BE  1A0A              dec.b   r2l
  000046C0  587001F6          beq     def_4688:16; jumptable 00004688 default case  ; XREF OUT: 0x000048BA:def_4688
loc_46C4:
  ; XREF IN: 0x00004688(Code_Near_Jump), 0x00006234(Data_Offset)
  000046C4  79010004          mov.w   #4, r1; jumptable 00004688 case 2
  000046C8  19A1              sub.w   e2, r1
  000046CA  17F1              exts.l  er1
  000046CC  6E18E26A          mov.b   @(-0x1D96:16,er1), r0l
  000046D0  6A88E144          mov.b   r0l, @0xFFFFE144:16  ; XREF OUT: 0xFFFFE144
  000046D4  6A18E1D77070      bset    #7, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  000046DA  1A0A              dec.b   r2l
  000046DC  587001DA          beq     def_4688:16; jumptable 00004688 default case  ; XREF OUT: 0x000048BA:def_4688
loc_46E0:
  ; XREF IN: 0x00004688(Code_Near_Jump), 0x00006234(Data_Offset)
  000046E0  79010005          mov.w   #5, r1; jumptable 00004688 case 3
  000046E4  19A1              sub.w   e2, r1
  000046E6  17F1              exts.l  er1
  000046E8  6E18E26A          mov.b   @(-0x1D96:16,er1), r0l
  000046EC  6A88E145          mov.b   r0l, @0xFFFFE145:16  ; XREF OUT: 0xFFFFE145
  000046F0  6A18E1D77070      bset    #7, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  000046F6  1A0A              dec.b   r2l
  000046F8  587001BE          beq     def_4688:16; jumptable 00004688 default case  ; XREF OUT: 0x000048BA:def_4688
loc_46FC:
  ; XREF IN: 0x00004688(Code_Near_Jump), 0x00006234(Data_Offset)
  000046FC  79010006          mov.w   #6, r1; jumptable 00004688 case 4
  00004700  19A1              sub.w   e2, r1
  00004702  17F1              exts.l  er1
  00004704  7A1100FFE26A      add.l   #unk_FFE26A, er1  ; XREF OUT: 0x00FFE26A:unk_FFE26A
  0000470A  6818              mov.b   @er1, r0l
  0000470C  6A88E146          mov.b   r0l, @0xFFFFE146:16  ; XREF OUT: 0xFFFFE146
  00004710  6A18E1D77070      bset    #7, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  00004716  1A0A              dec.b   r2l
  00004718  5870019E          beq     def_4688:16; jumptable 00004688 default case  ; XREF OUT: 0x000048BA:def_4688
loc_471C:
  ; XREF IN: 0x00004688(Code_Near_Jump), 0x00006234(Data_Offset)
  0000471C  79000007          mov.w   #7, r0; jumptable 00004688 case 5
  00004720  19A0              sub.w   e2, r0
  00004722  17F0              exts.l  er0
  00004724  6E08E26A          mov.b   @(-0x1D96:16,er0), r0l
  00004728  5E0041D8          jsr     sub_41D8:24  ; XREF OUT: 0x000041D8:sub_41D8
  0000472C  0C89              mov.b   r0l, r1l
  0000472E  A811              cmp.b   #0x11, r0l
  00004730  4214              bhi     loc_4746:8  ; XREF OUT: 0x00004746:loc_4746
  00004732  1A80              sub.l   er0, er0
  00004734  0C98              mov.b   r1l, r0l
  00004736  7A1000006254      add.l   #0x6254, er0
  0000473C  6809              mov.b   @er0, r1l
  0000473E  A9FF              cmp.b   #0xFF, r1l
  00004740  4704              beq     loc_4746:8  ; XREF OUT: 0x00004746:loc_4746
  00004742  6A89E147          mov.b   r1l, @0xFFFFE147:16  ; XREF OUT: 0xFFFFE147
loc_4746:
  ; XREF IN: 0x00004730(Code_Near_Jump), 0x00004740(Code_Near_Jump)
  00004746  6A18E1D77070      bset    #7, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  0000474C  1A0A              dec.b   r2l
  0000474E  58700168          beq     def_4688:16; jumptable 00004688 default case  ; XREF OUT: 0x000048BA:def_4688
loc_4752:
  ; XREF IN: 0x00004688(Code_Near_Jump), 0x00006234(Data_Offset)
  00004752  79010008          mov.w   #8, r1; jumptable 00004688 case 6
  00004756  19A1              sub.w   e2, r1
  00004758  17F1              exts.l  er1
  0000475A  7A1100FFE26A      add.l   #unk_FFE26A, er1  ; XREF OUT: 0x00FFE26A:unk_FFE26A
  00004760  6818              mov.b   @er1, r0l
  00004762  6A88E148          mov.b   r0l, @0xFFFFE148:16  ; XREF OUT: 0xFFFFE148
  00004766  6A18E1D77070      bset    #7, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  0000476C  1A0A              dec.b   r2l
  0000476E  58700148          beq     def_4688:16; jumptable 00004688 default case  ; XREF OUT: 0x000048BA:def_4688
loc_4772:
  ; XREF IN: 0x00004688(Code_Near_Jump), 0x00006234(Data_Offset)
  00004772  79000009          mov.w   #9, r0; jumptable 00004688 case 7
  00004776  19A0              sub.w   e2, r0
  00004778  17F0              exts.l  er0
  0000477A  6E09E26A          mov.b   @(-0x1D96:16,er0), r1l
  0000477E  E90F              and.b   #0xF, r1l
  00004780  6A89E149          mov.b   r1l, @0xFFFFE149:16  ; XREF OUT: 0xFFFFE149
  00004784  6A18E1D77070      bset    #7, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  0000478A  1A0A              dec.b   r2l
  0000478C  5870012A          beq     def_4688:16; jumptable 00004688 default case  ; XREF OUT: 0x000048BA:def_4688
loc_4790:
  ; XREF IN: 0x00004688(Code_Near_Jump), 0x00006234(Data_Offset)
  00004790  7900000A          mov.w   #0xA, r0; jumptable 00004688 case 8
  00004794  19A0              sub.w   e2, r0
  00004796  17F0              exts.l  er0
  00004798  6E09E26A          mov.b   @(-0x1D96:16,er0), r1l
  0000479C  6A89E14A          mov.b   r1l, @0xFFFFE14A:16  ; XREF OUT: 0xFFFFE14A
  000047A0  6A18E1D77070      bset    #7, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  000047A6  1A0A              dec.b   r2l
  000047A8  5870010E          beq     def_4688:16; jumptable 00004688 default case  ; XREF OUT: 0x000048BA:def_4688
loc_47AC:
  ; XREF IN: 0x00004688(Code_Near_Jump), 0x00006234(Data_Offset)
  000047AC  7900000B          mov.w   #0xB, r0; jumptable 00004688 case 9
  000047B0  19A0              sub.w   e2, r0
  000047B2  17F0              exts.l  er0
  000047B4  6E09E26A          mov.b   @(-0x1D96:16,er0), r1l
  000047B8  6A89E14B          mov.b   r1l, @0xFFFFE14B:16  ; XREF OUT: 0xFFFFE14B
  000047BC  6A18E1D77070      bset    #7, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  000047C2  1A0A              dec.b   r2l
  000047C4  587000F2          beq     def_4688:16; jumptable 00004688 default case  ; XREF OUT: 0x000048BA:def_4688
loc_47C8:
  ; XREF IN: 0x00004688(Code_Near_Jump), 0x00006234(Data_Offset)
  000047C8  7900000C          mov.w   #0xC, r0; jumptable 00004688 case 10
  000047CC  19A0              sub.w   e2, r0
  000047CE  17F0              exts.l  er0
  000047D0  6E09E26A          mov.b   @(-0x1D96:16,er0), r1l
  000047D4  6A89E14C          mov.b   r1l, @0xFFFFE14C:16  ; XREF OUT: 0xFFFFE14C
  000047D8  6A18E1D77070      bset    #7, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  000047DE  1A0A              dec.b   r2l
  000047E0  587000D6          beq     def_4688:16; jumptable 00004688 default case  ; XREF OUT: 0x000048BA:def_4688
loc_47E4:
  ; XREF IN: 0x00004688(Code_Near_Jump), 0x00006234(Data_Offset)
  000047E4  7900000D          mov.w   #0xD, r0; jumptable 00004688 case 11
  000047E8  19A0              sub.w   e2, r0
  000047EA  17F0              exts.l  er0
  000047EC  6E09E26A          mov.b   @(-0x1D96:16,er0), r1l
  000047F0  6A89E14D          mov.b   r1l, @0xFFFFE14D:16  ; XREF OUT: 0xFFFFE14D
  000047F4  6A18E1D77070      bset    #7, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  000047FA  1A0A              dec.b   r2l
  000047FC  587000BA          beq     def_4688:16; jumptable 00004688 default case  ; XREF OUT: 0x000048BA:def_4688
loc_4800:
  ; XREF IN: 0x00004688(Code_Near_Jump), 0x00006234(Data_Offset)
  00004800  7900000E          mov.w   #0xE, r0; jumptable 00004688 case 12
  00004804  19A0              sub.w   e2, r0
  00004806  17F0              exts.l  er0
  00004808  6E09E26A          mov.b   @(-0x1D96:16,er0), r1l
  0000480C  E90F              and.b   #0xF, r1l
  0000480E  6A89E14E          mov.b   r1l, @0xFFFFE14E:16  ; XREF OUT: 0xFFFFE14E
  00004812  6A18E1D77050      bset    #5, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  00004818  1A0A              dec.b   r2l
  0000481A  5870009C          beq     def_4688:16; jumptable 00004688 default case  ; XREF OUT: 0x000048BA:def_4688
loc_481E:
  ; XREF IN: 0x00004688(Code_Near_Jump), 0x00006234(Data_Offset)
  0000481E  7900000F          mov.w   #0xF, r0; jumptable 00004688 case 13
  00004822  19A0              sub.w   e2, r0
  00004824  17F0              exts.l  er0
  00004826  7A0300FFE26A      mov.l   #unk_FFE26A, er3  ; XREF OUT: 0x00FFE26A:unk_FFE26A
  0000482C  0AB0              add.l   er3, er0
  0000482E  6809              mov.b   @er0, r1l
  00004830  1A0A              dec.b   r2l
  00004832  A9FF              cmp.b   #0xFF, r1l
  00004834  4616              bne     loc_484C:8  ; XREF OUT: 0x0000484C:loc_484C
  00004836  0CAA              mov.b   r2l, r2l
  00004838  4716              beq     loc_4850:8  ; XREF OUT: 0x00004850:loc_4850
  0000483A  79000010          mov.w   #0x10, r0
  0000483E  19A0              sub.w   e2, r0
  00004840  17F0              exts.l  er0
  00004842  0AB0              add.l   er3, er0
  00004844  6809              mov.b   @er0, r1l
  00004846  C9F0              or.b    #0xF0, r1l
  00004848  1A0A              dec.b   r2l
  0000484A  F201              mov.b   #1, r2h
loc_484C:
  ; XREF IN: 0x00004834(Code_Near_Jump)
  0000484C  6A89E14F          mov.b   r1l, @0xFFFFE14F:16  ; XREF OUT: 0xFFFFE14F
loc_4850:
  ; XREF IN: 0x00004838(Code_Near_Jump)
  00004850  6A18E1D77050      bset    #5, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  00004856  0CAA              mov.b   r2l, r2l
  00004858  4760              beq     def_4688:8; jumptable 00004688 default case  ; XREF OUT: 0x000048BA:def_4688
loc_485A:
  ; XREF IN: 0x00004688(Code_Near_Jump), 0x00006234(Data_Offset)
  0000485A  0C28              mov.b   r2h, r0l; jumptable 00004688 case 14
  0000485C  1750              extu.w  r0
  0000485E  0D09              mov.w   r0, e1
  00004860  19A0              sub.w   e2, r0
  00004862  79100010          add.w   #0x10, r0
  00004866  17F0              exts.l  er0
  00004868  7A0300FFE26A      mov.l   #unk_FFE26A, er3  ; XREF OUT: 0x00FFE26A:unk_FFE26A
  0000486E  0AB0              add.l   er3, er0
  00004870  6809              mov.b   @er0, r1l
  00004872  1A0A              dec.b   r2l
  00004874  0CA1              mov.b   r2l, r1h
  00004876  A9FF              cmp.b   #0xFF, r1l
  00004878  4618              bne     loc_4892:8  ; XREF OUT: 0x00004892:loc_4892
  0000487A  0C11              mov.b   r1h, r1h
  0000487C  4718              beq     loc_4896:8  ; XREF OUT: 0x00004896:loc_4896
  0000487E  19A9              sub.w   e2, e1
  00004880  79190011          add.w   #0x11, e1
  00004884  0D90              mov.w   e1, r0
  00004886  17F0              exts.l  er0
  00004888  0AB0              add.l   er3, er0
  0000488A  6809              mov.b   @er0, r1l
  0000488C  C9F0              or.b    #0xF0, r1l
  0000488E  1A01              dec.b   r1h
  00004890  0A02              inc.b   r2h
loc_4892:
  ; XREF IN: 0x00004878(Code_Near_Jump)
  00004892  6A89E150          mov.b   r1l, @0xFFFFE150:16  ; XREF OUT: 0xFFFFE150
loc_4896:
  ; XREF IN: 0x0000487C(Code_Near_Jump)
  00004896  6A18E1D77050      bset    #5, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  0000489C  0C11              mov.b   r1h, r1h
  0000489E  471A              beq     def_4688:8; jumptable 00004688 default case  ; XREF OUT: 0x000048BA:def_4688
loc_48A0:
  ; XREF IN: 0x00004688(Code_Near_Jump), 0x00006234(Data_Offset)
  000048A0  0C28              mov.b   r2h, r0l; jumptable 00004688 case 15
  000048A2  1750              extu.w  r0
  000048A4  19A0              sub.w   e2, r0
  000048A6  79100011          add.w   #0x11, r0
  000048AA  17F0              exts.l  er0
  000048AC  6E09E26A          mov.b   @(-0x1D96:16,er0), r1l
  000048B0  6A89E151          mov.b   r1l, @0xFFFFE151:16  ; XREF OUT: 0xFFFFE151
  000048B4  6A18E1D77020      bset    #2, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
def_4688:
  ; XREF IN: 0x00004656(Code_Near_Jump), 0x0000465C(Code_Near_Jump), 0x00004670(Code_Near_Jump), 0x000046A4(Code_Near_Jump), 0x000046C0(Code_Near_Jump), 0x000046DC(Code_Near_Jump), 0x000046F8(Code_Near_Jump), 0x00004718(Code_Near_Jump), ... (+10)
  000048BA  01106D73          ldm.l   @sp+, er2-er3; jumptable 00004688 default case
  000048BE  5470              rts
