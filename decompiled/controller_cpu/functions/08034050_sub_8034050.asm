; ============================================================================
; Function: sub_8034050
; Address:  0x08034050 - 0x08034372 (size=802 bytes, chunks=1)
; Callees (7):
;   -> 0x0803C078 (sub_803C078) [Code_Near_Call]
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0803AA9A (sub_803AA9A) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803B280 (sub_803B280) [Code_Near_Call]
;   -> 0x0803BDA6 (sub_803BDA6) [Code_Near_Call]
;   -> 0x0803B380 (sub_803B380) [Code_Near_Call]
; ============================================================================

sub_8034050:
  ; XREF IN: 0x08040744(Data_Offset)
  08034050  30B5              PUSH    {R4,R5,LR}
  08034052  89B0              SUB     SP, SP, #0x24
  08034054  C74C              LDR     R4, =unk_20001044  ; XREF OUT: 0x08034374:off_8034374, 0x20001044:unk_20001044
  08034056  94F82700          LDRB.W  R0, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  0803405A  0006              LSLS    R0, R0, #0x18
  0803405C  05D5              BPL     loc_803406A  ; XREF OUT: 0x0803406A:loc_803406A
  0803405E  0023              MOVS    R3, #0
  08034060  C54A              LDR     R2, =unk_804AB08  ; XREF OUT: 0x08034378:off_8034378, 0x0804AB08:unk_804AB08
  08034062  0021              MOVS    R1, #0
  08034064  0846              MOV     R0, R1
  08034066  08F007F8          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_803406A:
  ; XREF IN: 0x0803405C(Code_Near_Jump)
  0803406A  94F82700          LDRB.W  R0, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  0803406E  0009              LSRS    R0, R0, #4
  08034070  00F00700          AND.W   R0, R0, #7
  08034074  411E              SUBS    R1, R0, #1
  08034076  0329              CMP     R1, #3
  08034078  09D8              BHI     loc_803408E  ; XREF OUT: 0x0803408E:loc_803408E
  0803407A  0023              MOVS    R3, #0
  0803407C  BF49              LDR     R1, =unk_804ABB0  ; XREF OUT: 0x0803437C:off_803437C, 0x0804ABB0:unk_804ABB0
  0803407E  01EBC000          ADD.W   R0, R1, R0,LSL#3
  08034082  A0F10802          SUB.W   R2, R0, #8
  08034086  0A21              MOVS    R1, #0xA
  08034088  0020              MOVS    R0, #0
  0803408A  07F0F5FF          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_803408E:
  ; XREF IN: 0x08034078(Code_Near_Jump)
  0803408E  04F22705          ADDW    R5, R4, #0x27 ; '''
  08034092  287A              LDRB    R0, [R5,#(byte_20001073 - 0x2000106B)]  ; XREF OUT: 0x20001073:byte_20001073
  08034094  0106              LSLS    R1, R0, #0x18
  08034096  3FD5              BPL     loc_8034118  ; XREF OUT: 0x08034118:loc_8034118
  08034098  697A              LDRB    R1, [R5,#(byte_20001074 - 0x2000106B)]  ; XREF OUT: 0x20001074:byte_20001074
  0803409A  0129              CMP     R1, #1
  0803409C  0CBF              ITE EQ
  0803409E  2921              MOVEQ   R1, #0x29 ; ')'
  080340A0  2A21              MOVNE   R1, #0x2A ; '*'
  080340A2  1C22              MOVS    R2, #0x1C
  080340A4  8DF80820          STRB.W  R2, [SP,#0x30+var_28]
  080340A8  0022              MOVS    R2, #0
  080340AA  8DF80920          STRB.W  R2, [SP,#0x30+var_27]
  080340AE  2A22              MOVS    R2, #0x2A ; '*'
  080340B0  8DF80A20          STRB.W  R2, [SP,#0x30+var_26]
  080340B4  0F22              MOVS    R2, #0xF
  080340B6  8DF80B20          STRB.W  R2, [SP,#0x30+var_25]
  080340BA  4209              LSRS    R2, R0, #5
  080340BC  12F00302          ANDS.W  R2, R2, #3
  080340C0  03D0              BEQ     loc_80340CA  ; XREF OUT: 0x080340CA:loc_80340CA
  080340C2  022A              CMP     R2, #2
  080340C4  0FD0              BEQ     loc_80340E6  ; XREF OUT: 0x080340E6:loc_80340E6
  080340C6  1CD3              BCC     loc_8034102  ; XREF OUT: 0x08034102:loc_8034102
  080340C8  26E0              B       loc_8034118  ; XREF OUT: 0x08034118:loc_8034118
loc_80340CA:
  ; XREF IN: 0x080340C0(Code_Near_Jump)
  080340CA  0207              LSLS    R2, R0, #0x1C
  080340CC  48BF              IT MI
  080340CE  DFF8EC07          LDRMI.W R0, =0x802ED50  ; XREF OUT: 0x080348BC:dword_80348BC
  080340D2  18D4              BMI     loc_8034106  ; XREF OUT: 0x08034106:loc_8034106
  080340D4  C006              LSLS    R0, R0, #0x1B
  080340D6  48BF              IT MI
  080340D8  DFF8E407          LDRMI.W R0, =0x802ED58  ; XREF OUT: 0x080348C0:dword_80348C0
  080340DC  13D4              BMI     loc_8034106  ; XREF OUT: 0x08034106:loc_8034106
  080340DE  02A8              ADD     R0, SP, #0x30+var_28
  080340E0  06F0D4F9          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  080340E4  18E0              B       loc_8034118  ; XREF OUT: 0x08034118:loc_8034118
loc_80340E6:
  ; XREF IN: 0x080340C4(Code_Near_Jump)
  080340E6  DFF8DC27          LDR.W   R2, =0x802ECD0  ; XREF OUT: 0x080348C4:dword_80348C4
  080340EA  0307              LSLS    R3, R0, #0x1C
  080340EC  48BF              IT MI
  080340EE  02F27800          ADDWMI  R0, R2, #0x78 ; 'x'
  080340F2  08D4              BMI     loc_8034106  ; XREF OUT: 0x08034106:loc_8034106
  080340F4  C006              LSLS    R0, R0, #0x1B
  080340F6  54BF              ITE PL
  080340F8  02F26800          ADDWPL  R0, R2, #0x68 ; 'h'
  080340FC  02F27000          ADDWMI  R0, R2, #0x70 ; 'p'
  08034100  01E0              B       loc_8034106  ; XREF OUT: 0x08034106:loc_8034106
loc_8034102:
  ; XREF IN: 0x080340C6(Code_Near_Jump)
  08034102  DFF8C407          LDR.W   R0, =0x802ED20  ; XREF OUT: 0x080348C8:dword_80348C8
loc_8034106:
  ; XREF IN: 0x080340D2(Code_Near_Jump), 0x080340DC(Code_Near_Jump), 0x080340F2(Code_Near_Jump), 0x08034100(Code_Near_Jump)
  08034106  0390              STR     R0, [SP,#0x30+var_24]
  08034108  0020              MOVS    R0, #0
  0803410A  0190              STR     R0, [SP,#0x30+var_2C]
  0803410C  0090              STR     R0, [SP,#0x30+var_30]
  0803410E  03AB              ADD     R3, SP, #0x30+var_24
  08034110  0022              MOVS    R2, #0
  08034112  02A8              ADD     R0, SP, #0x30+var_28
  08034114  06F0C1FC          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
loc_8034118:
  ; XREF IN: 0x08034096(Code_Near_Jump), 0x080340C8(Code_Near_Jump), 0x080340E4(Code_Near_Jump)
  08034118  A878              LDRB    R0, [R5,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  0803411A  8009              LSRS    R0, R0, #6
  0803411C  0128              CMP     R0, #1
  0803411E  02D0              BEQ     loc_8034126  ; XREF OUT: 0x08034126:loc_8034126
  08034120  0228              CMP     R0, #2
  08034122  04D0              BEQ     loc_803412E  ; XREF OUT: 0x0803412E:loc_803412E
  08034124  0AE0              B       loc_803413C  ; XREF OUT: 0x0803413C:loc_803413C
loc_8034126:
  ; XREF IN: 0x0803411E(Code_Near_Jump)
  08034126  0023              MOVS    R3, #0
  08034128  DFF8A027          LDR.W   R2, =unk_804B214  ; XREF OUT: 0x080348CC:off_80348CC, 0x0804B214:unk_804B214
  0803412C  02E0              B       loc_8034134  ; XREF OUT: 0x08034134:loc_8034134
loc_803412E:
  ; XREF IN: 0x08034122(Code_Near_Jump)
  0803412E  0023              MOVS    R3, #0
  08034130  DFF89C27          LDR.W   R2, =unk_804B21C  ; XREF OUT: 0x080348D0:off_80348D0, 0x0804B21C:unk_804B21C
loc_8034134:
  ; XREF IN: 0x0803412C(Code_Near_Jump)
  08034134  0021              MOVS    R1, #0
  08034136  4B20              MOVS    R0, #0x4B ; 'K'
  08034138  07F09EFF          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_803413C:
  ; XREF IN: 0x08034124(Code_Near_Jump)
  0803413C  A878              LDRB    R0, [R5,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  0803413E  0009              LSRS    R0, R0, #4
  08034140  00F00300          AND.W   R0, R0, #3
  08034144  0128              CMP     R0, #1
  08034146  02D0              BEQ     loc_803414E  ; XREF OUT: 0x0803414E:loc_803414E
  08034148  0228              CMP     R0, #2
  0803414A  04D0              BEQ     loc_8034156  ; XREF OUT: 0x08034156:loc_8034156
  0803414C  0AE0              B       loc_8034164  ; XREF OUT: 0x08034164:loc_8034164
loc_803414E:
  ; XREF IN: 0x08034146(Code_Near_Jump)
  0803414E  0023              MOVS    R3, #0
  08034150  DFF88027          LDR.W   R2, =unk_804B3B4  ; XREF OUT: 0x080348D4:off_80348D4, 0x0804B3B4:unk_804B3B4
  08034154  02E0              B       loc_803415C  ; XREF OUT: 0x0803415C:loc_803415C
loc_8034156:
  ; XREF IN: 0x0803414A(Code_Near_Jump)
  08034156  0023              MOVS    R3, #0
  08034158  DFF87C27          LDR.W   R2, =unk_804B3BC  ; XREF OUT: 0x080348D8:off_80348D8, 0x0804B3BC:unk_804B3BC
loc_803415C:
  ; XREF IN: 0x08034154(Code_Near_Jump)
  0803415C  0A21              MOVS    R1, #0xA
  0803415E  4B20              MOVS    R0, #0x4B ; 'K'
  08034160  07F08AFF          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8034164:
  ; XREF IN: 0x0803414C(Code_Near_Jump)
  08034164  287A              LDRB    R0, [R5,#(byte_20001073 - 0x2000106B)]  ; XREF OUT: 0x20001073:byte_20001073
  08034166  4107              LSLS    R1, R0, #0x1D
  08034168  22D5              BPL     loc_80341B0  ; XREF OUT: 0x080341B0:loc_80341B0
  0803416A  00F00300          AND.W   R0, R0, #3
  0803416E  411E              SUBS    R1, R0, #1
  08034170  0229              CMP     R1, #2
  08034172  1DD8              BHI     loc_80341B0  ; XREF OUT: 0x080341B0:loc_80341B0
  08034174  6721              MOVS    R1, #0x67 ; 'g'
  08034176  8DF80810          STRB.W  R1, [SP,#0x30+var_28]
  0803417A  0021              MOVS    R1, #0
  0803417C  8DF80910          STRB.W  R1, [SP,#0x30+var_27]
  08034180  1B21              MOVS    R1, #0x1B
  08034182  8DF80A10          STRB.W  R1, [SP,#0x30+var_26]
  08034186  0F21              MOVS    R1, #0xF
  08034188  8DF80B10          STRB.W  R1, [SP,#0x30+var_25]
  0803418C  7D49              LDR     R1, =unk_804B550  ; XREF OUT: 0x08034384:off_8034384, 0x0804B550:unk_804B550
  0803418E  01EBC000          ADD.W   R0, R1, R0,LSL#3
  08034192  0838              SUBS    R0, #8
  08034194  0390              STR     R0, [SP,#0x30+var_24]
  08034196  687A              LDRB    R0, [R5,#(byte_20001074 - 0x2000106B)]  ; XREF OUT: 0x20001074:byte_20001074
  08034198  0228              CMP     R0, #2
  0803419A  0CBF              ITE EQ
  0803419C  2921              MOVEQ   R1, #0x29 ; ')'
  0803419E  2A21              MOVNE   R1, #0x2A ; '*'
  080341A0  0020              MOVS    R0, #0
  080341A2  0190              STR     R0, [SP,#0x30+var_2C]
  080341A4  0090              STR     R0, [SP,#0x30+var_30]
  080341A6  03AB              ADD     R3, SP, #0x30+var_24
  080341A8  0022              MOVS    R2, #0
  080341AA  02A8              ADD     R0, SP, #0x30+var_28
  080341AC  06F075FC          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
loc_80341B0:
  ; XREF IN: 0x08034168(Code_Near_Jump), 0x08034172(Code_Near_Jump)
  080341B0  94F82700          LDRB.W  R0, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  080341B4  0007              LSLS    R0, R0, #0x1C
  080341B6  05D5              BPL     loc_80341C4  ; XREF OUT: 0x080341C4:loc_80341C4
  080341B8  0023              MOVS    R3, #0
  080341BA  734A              LDR     R2, =unk_804ABD4  ; XREF OUT: 0x08034388:off_8034388, 0x0804ABD4:unk_804ABD4
  080341BC  0021              MOVS    R1, #0
  080341BE  8520              MOVS    R0, #0x85
  080341C0  07F05AFF          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_80341C4:
  ; XREF IN: 0x080341B6(Code_Near_Jump)
  080341C4  A878              LDRB    R0, [R5,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  080341C6  8007              LSLS    R0, R0, #0x1E
  080341C8  05D5              BPL     loc_80341D6  ; XREF OUT: 0x080341D6:loc_80341D6
  080341CA  0023              MOVS    R3, #0
  080341CC  6F4A              LDR     R2, =unk_804AC14  ; XREF OUT: 0x0803438C:off_803438C, 0x0804AC14:unk_804AC14
  080341CE  0021              MOVS    R1, #0
  080341D0  8B20              MOVS    R0, #0x8B
  080341D2  07F051FF          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_80341D6:
  ; XREF IN: 0x080341C8(Code_Near_Jump)
  080341D6  A878              LDRB    R0, [R5,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  080341D8  C0F38100          UBFX.W  R0, R0, #2, #2
  080341DC  0128              CMP     R0, #1
  080341DE  04BF              ITT EQ
  080341E0  0023              MOVEQ   R3, #0
  080341E2  6B4A              LDREQ   R2, =unk_804ABF4  ; XREF OUT: 0x08034390:off_8034390, 0x0804ABF4:unk_804ABF4
  080341E4  03D0              BEQ     loc_80341EE  ; XREF OUT: 0x080341EE:loc_80341EE
  080341E6  0228              CMP     R0, #2
  080341E8  05D1              BNE     loc_80341F6  ; XREF OUT: 0x080341F6:loc_80341F6
  080341EA  0023              MOVS    R3, #0
  080341EC  694A              LDR     R2, =unk_804ABFC  ; XREF OUT: 0x08034394:off_8034394, 0x0804ABFC:unk_804ABFC
loc_80341EE:
  ; XREF IN: 0x080341E4(Code_Near_Jump)
  080341EE  0021              MOVS    R1, #0
  080341F0  9920              MOVS    R0, #0x99
  080341F2  07F041FF          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_80341F6:
  ; XREF IN: 0x080341E8(Code_Near_Jump)
  080341F6  94F82700          LDRB.W  R0, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  080341FA  4008              LSRS    R0, R0, #1
  080341FC  00F00300          AND.W   R0, R0, #3
  08034200  411E              SUBS    R1, R0, #1
  08034202  0129              CMP     R1, #1
  08034204  09D8              BHI     loc_803421A  ; XREF OUT: 0x0803421A:loc_803421A
  08034206  0023              MOVS    R3, #0
  08034208  6349              LDR     R1, =unk_804AC2C  ; XREF OUT: 0x08034398:off_8034398, 0x0804AC2C:unk_804AC2C
  0803420A  01EBC000          ADD.W   R0, R1, R0,LSL#3
  0803420E  A0F10802          SUB.W   R2, R0, #8
  08034212  0021              MOVS    R1, #0
  08034214  A320              MOVS    R0, #0xA3
  08034216  07F02FFF          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_803421A:
  ; XREF IN: 0x08034204(Code_Near_Jump)
  0803421A  AD20              MOVS    R0, #0xAD
  0803421C  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  08034220  0020              MOVS    R0, #0
  08034222  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  08034226  0B20              MOVS    R0, #0xB
  08034228  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803422C  0220              MOVS    R0, #2
  0803422E  8DF81400          STRB.W  R0, [SP,#0x30+var_1C]
  08034232  0421              MOVS    R1, #4
  08034234  04F13100          ADD.W   R0, R4, #0x31 ; '1'
  08034238  FBF776FD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803423C  8DF81C00          STRB.W  R0, [SP,#0x30+var_14]
  08034240  04F23100          ADDW    R0, R4, #0x31 ; '1'
  08034244  0690              STR     R0, [SP,#0x30+var_18]
  08034246  0020              MOVS    R0, #0
  08034248  8DF81D00          STRB.W  R0, [SP,#0x30+var_13]
  0803424C  8DF81E00          STRB.W  R0, [SP,#0x30+var_12]
  08034250  0023              MOVS    R3, #0
  08034252  AA7B              LDRB    R2, [R5,#(byte_20001079 - 0x2000106B)]  ; XREF OUT: 0x20001079:byte_20001079
  08034254  05A9              ADD     R1, SP, #0x30+var_1C
  08034256  02A8              ADD     R0, SP, #0x30+var_28
  08034258  07F012F8          BL      sub_803B280  ; XREF OUT: 0x0803B280:sub_803B280
  0803425C  6878              LDRB    R0, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  0803425E  8009              LSRS    R0, R0, #6
  08034260  411E              SUBS    R1, R0, #1
  08034262  0229              CMP     R1, #2
  08034264  0AD8              BHI     loc_803427C  ; XREF OUT: 0x0803427C:loc_803427C
  08034266  0023              MOVS    R3, #0
  08034268  DFF80416          LDR.W   R1, =unk_804AC60  ; XREF OUT: 0x08034870:off_8034870, 0x0804AC60:unk_804AC60
  0803426C  01EBC000          ADD.W   R0, R1, R0,LSL#3
  08034270  A0F10802          SUB.W   R2, R0, #8
  08034274  0A21              MOVS    R1, #0xA
  08034276  8820              MOVS    R0, #0x88
  08034278  07F0FEFE          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_803427C:
  ; XREF IN: 0x08034264(Code_Near_Jump)
  0803427C  6878              LDRB    R0, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  0803427E  8006              LSLS    R0, R0, #0x1A
  08034280  06D5              BPL     loc_8034290  ; XREF OUT: 0x08034290:loc_8034290
  08034282  0023              MOVS    R3, #0
  08034284  DFF8E025          LDR.W   R2, =unk_804AC84  ; XREF OUT: 0x08034868:off_8034868, 0x0804AC84:unk_804AC84
  08034288  0A21              MOVS    R1, #0xA
  0803428A  9220              MOVS    R0, #0x92
  0803428C  07F0F4FE          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8034290:
  ; XREF IN: 0x08034280(Code_Near_Jump)
  08034290  6878              LDRB    R0, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  08034292  00F01F00          AND.W   R0, R0, #0x1F
  08034296  411E              SUBS    R1, R0, #1
  08034298  0329              CMP     R1, #3
  0803429A  0AD8              BHI     loc_80342B2  ; XREF OUT: 0x080342B2:loc_80342B2
  0803429C  0023              MOVS    R3, #0
  0803429E  DFF8C015          LDR.W   R1, =unk_804ADBC  ; XREF OUT: 0x08034860:off_8034860, 0x0804ADBC:unk_804ADBC
  080342A2  01EBC000          ADD.W   R0, R1, R0,LSL#3
  080342A6  00F11802          ADD.W   R2, R0, #0x18
  080342AA  0A21              MOVS    R1, #0xA
  080342AC  9920              MOVS    R0, #0x99
  080342AE  07F0E3FE          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_80342B2:
  ; XREF IN: 0x0803429A(Code_Near_Jump)
  080342B2  E878              LDRB    R0, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  080342B4  0006              LSLS    R0, R0, #0x18
  080342B6  05D5              BPL     loc_80342C4  ; XREF OUT: 0x080342C4:loc_80342C4
  080342B8  0023              MOVS    R3, #0
  080342BA  394A              LDR     R2, =unk_804AF04  ; XREF OUT: 0x080343A0:off_80343A0, 0x0804AF04:unk_804AF04
  080342BC  0A21              MOVS    R1, #0xA
  080342BE  B920              MOVS    R0, #0xB9
  080342C0  07F0DAFE          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_80342C4:
  ; XREF IN: 0x080342B6(Code_Near_Jump)
  080342C4  07F06FFD          BL      sub_803BDA6  ; XREF OUT: 0x0803BDA6:sub_803BDA6
  080342C8  94F89800          LDRB.W  R0, [R4,#(byte_200010DC - 0x20001044)]  ; XREF OUT: 0x200010DC:byte_200010DC
  080342CC  0A28              CMP     R0, #0xA
  080342CE  14D0              BEQ     loc_80342FA  ; XREF OUT: 0x080342FA:loc_80342FA
  080342D0  0020              MOVS    R0, #0
  080342D2  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  080342D6  4520              MOVS    R0, #0x45 ; 'E'
  080342D8  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  080342DC  6879              LDRB    R0, [R5,#(byte_20001070 - 0x2000106B)]  ; XREF OUT: 0x20001070:byte_20001070
  080342DE  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  080342E2  A879              LDRB    R0, [R5,#(byte_20001071 - 0x2000106B)]  ; XREF OUT: 0x20001071:byte_20001071
  080342E4  8DF81100          STRB.W  R0, [SP,#0x30+var_1F]
  080342E8  E879              LDRB    R0, [R5,#(byte_20001072 - 0x2000106B)]  ; XREF OUT: 0x20001072:byte_20001072
  080342EA  8DF81200          STRB.W  R0, [SP,#0x30+var_1E]
  080342EE  2879              LDRB    R0, [R5,#(byte_2000106F - 0x2000106B)]  ; XREF OUT: 0x2000106F:byte_2000106F
  080342F0  4209              LSRS    R2, R0, #5
  080342F2  04A9              ADD     R1, SP, #0x30+var_20
  080342F4  02A8              ADD     R0, SP, #0x30+var_28
  080342F6  07F043F8          BL      sub_803B380  ; XREF OUT: 0x0803B380:sub_803B380
loc_80342FA:
  ; XREF IN: 0x080342CE(Code_Near_Jump)
  080342FA  E878              LDRB    R0, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  080342FC  4006              LSLS    R0, R0, #0x19
  080342FE  06D5              BPL     loc_803430E  ; XREF OUT: 0x0803430E:loc_803430E
  08034300  0023              MOVS    R3, #0
  08034302  DFF87825          LDR.W   R2, =unk_804AF84  ; XREF OUT: 0x0803487C:off_803487C, 0x0804AF84:unk_804AF84
  08034306  4321              MOVS    R1, #0x43 ; 'C'
  08034308  8F20              MOVS    R0, #0x8F
  0803430A  07F0B5FE          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_803430E:
  ; XREF IN: 0x080342FE(Code_Near_Jump)
  0803430E  E878              LDRB    R0, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08034310  C008              LSRS    R0, R0, #3
  08034312  00F00700          AND.W   R0, R0, #7
  08034316  411E              SUBS    R1, R0, #1
  08034318  0329              CMP     R1, #3
  0803431A  0AD8              BHI     loc_8034332  ; XREF OUT: 0x08034332:loc_8034332
  0803431C  0023              MOVS    R3, #0
  0803431E  DFF86415          LDR.W   R1, =unk_804B02C  ; XREF OUT: 0x08034884:off_8034884, 0x0804B02C:unk_804B02C
  08034322  01EBC000          ADD.W   R0, R1, R0,LSL#3
  08034326  A0F10802          SUB.W   R2, R0, #8
  0803432A  4321              MOVS    R1, #0x43 ; 'C'
  0803432C  A720              MOVS    R0, #0xA7
  0803432E  07F0A3FE          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8034332:
  ; XREF IN: 0x0803431A(Code_Near_Jump)
  08034332  E878              LDRB    R0, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08034334  4007              LSLS    R0, R0, #0x1D
  08034336  06D5              BPL     loc_8034346  ; XREF OUT: 0x08034346:loc_8034346
  08034338  0023              MOVS    R3, #0
  0803433A  DFF86025          LDR.W   R2, =unk_804B2C4  ; XREF OUT: 0x0803489C:off_803489C, 0x0804B2C4:unk_804B2C4
  0803433E  4D21              MOVS    R1, #0x4D ; 'M'
  08034340  8920              MOVS    R0, #0x89
  08034342  07F099FE          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8034346:
  ; XREF IN: 0x08034336(Code_Near_Jump)
  08034346  E878              LDRB    R0, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08034348  8007              LSLS    R0, R0, #0x1E
  0803434A  06D5              BPL     loc_803435A  ; XREF OUT: 0x0803435A:loc_803435A
  0803434C  0023              MOVS    R3, #0
  0803434E  DFF85425          LDR.W   R2, =unk_804B180  ; XREF OUT: 0x080348A4:off_80348A4, 0x0804B180:unk_804B180
  08034352  4D21              MOVS    R1, #0x4D ; 'M'
  08034354  9A20              MOVS    R0, #0x9A
  08034356  07F08FFE          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_803435A:
  ; XREF IN: 0x0803434A(Code_Near_Jump)
  0803435A  E878              LDRB    R0, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  0803435C  C007              LSLS    R0, R0, #0x1F
  0803435E  06D5              BPL     loc_803436E  ; XREF OUT: 0x0803436E:loc_803436E
  08034360  0023              MOVS    R3, #0
  08034362  DFF84425          LDR.W   R2, =unk_804B144  ; XREF OUT: 0x080348A8:off_80348A8, 0x0804B144:unk_804B144
  08034366  4D21              MOVS    R1, #0x4D ; 'M'
  08034368  B520              MOVS    R0, #0xB5
  0803436A  07F085FE          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_803436E:
  ; XREF IN: 0x0803435E(Code_Near_Jump)
  0803436E  09B0              ADD     SP, SP, #0x24 ; '$'
  08034370  30BD              POP     {R4,R5,PC}
