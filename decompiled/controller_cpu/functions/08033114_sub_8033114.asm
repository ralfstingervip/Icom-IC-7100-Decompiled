; ============================================================================
; Function: sub_8033114
; Address:  0x08033114 - 0x08033258 (size=324 bytes, chunks=1)
; Callers (1):
;   <- 0x08066C54 (FwTrailer_Entry) [Code_Near_Jump]
; Callees (7):
;   -> 0x08030648 (sub_8030648) [Code_Near_Call]
;   -> 0x0803337C (sub_803337C) [Code_Near_Call]
;   -> 0x08033490 (sub_8033490) [Code_Near_Call]
;   -> 0x08040BB4 (sub_8040BB4) [Code_Near_Call]
;   -> 0x08033258 (sub_8033258) [Code_Near_Call]
;   -> 0x08040C28 (sub_8040C28) [Code_Near_Call]
;   -> 0x08040C7A (sub_8040C7A) [Code_Near_Call]
; ============================================================================

sub_8033114:
  ; XREF IN: 0x08066C54(Code_Near_Jump)
  08033114  2DE9F041          PUSH.W  {R4-R8,LR}
  08033118  964D              LDR     R5, =dword_20013440  ; XREF OUT: 0x08033374:off_8033374, 0x20013440:dword_20013440
  0803311A  2421              MOVS    R1, #0x24 ; '$'
  0803311C  2846              MOV     R0, R5
  0803311E  FDF793FA          BL      sub_8030648  ; XREF OUT: 0x08030648:sub_8030648
  08033122  0120              MOVS    R0, #1
  08033124  E870              STRB    R0, [R5,#(dword_20013440+3 - 0x20013440)]  ; XREF OUT: 0x20013443
  08033126  00F029F9          BL      sub_803337C  ; XREF OUT: 0x0803337C:sub_803337C
  0803312A  5FEA0008          MOVS.W  R8, R0
  0803312E  04D1              BNE     loc_803313A  ; XREF OUT: 0x0803313A:loc_803313A
  08033130  914E              LDR     R6, =off_8066FA4  ; XREF OUT: 0x08033378:off_8033378, 0x08066FA4:off_8066FA4
  08033132  378B              LDRH    R7, [R6,#(word_8066FBC - 0x8066FA4)]  ; XREF OUT: 0x08066FBC:word_8066FBC
  08033134  17B9              CBNZ    R7, loc_803313C  ; XREF OUT: 0x0803313C:loc_803313C
  08033136  6FF01008          MOV     R8, #0xFFFFFFEF
loc_803313A:
  ; XREF IN: 0x0803312E(Code_Near_Jump)
  0803313A  8AE0              B       loc_8033252  ; XREF OUT: 0x08033252:loc_8033252
loc_803313C:
  ; XREF IN: 0x08033134(Code_Near_Jump)
  0803313C  0024              MOVS    R4, #0
  0803313E  10E0              B       loc_8033162  ; XREF OUT: 0x08033162:loc_8033162
loc_8033140:
  ; XREF IN: 0x08033158(Code_Near_Jump)
  08033140  4388              LDRH    R3, [R0,#2]
  08033142  9B18              ADDS    R3, R3, R2
  08033144  1360              STR     R3, [R2]
  08033146  4388              LDRH    R3, [R0,#2]
  08033148  9A18              ADDS    R2, R3, R2
  0803314A  8B88              LDRH    R3, [R1,#4]
  0803314C  5B1C              ADDS    R3, R3, #1
loc_803314E:
  ; XREF IN: 0x08033244(Code_Near_Jump)
  0803314E  8B80              STRH    R3, [R1,#4]
  08033150  8B88              LDRH    R3, [R1,#4]
  08033152  B0F800C0          LDRH.W  R12, [R0]
  08033156  6345              CMP     R3, R12
  08033158  F2D3              BCC     loc_8033140  ; XREF OUT: 0x08033140:loc_8033140
  0803315A  0020              MOVS    R0, #0
  0803315C  1060              STR     R0, [R2]
loc_803315E:
  ; XREF IN: 0x080331A6(Code_Near_Jump), 0x080331B2(Code_Near_Jump), 0x080331CA(Code_Near_Jump), 0x080331E0(Code_Near_Jump), 0x080331F0(Code_Near_Jump), 0x08033202(Code_Near_Jump), 0x08033214(Code_Near_Jump), 0x08033226(Code_Near_Jump)
  0803315E  601C              ADDS    R0, R4, #1
  08033160  C4B2              UXTB    R4, R0
loc_8033162:
  ; XREF IN: 0x0803313E(Code_Near_Jump)
  08033162  F07E              LDRB    R0, [R6,#(byte_8066FBF - 0x8066FA4)]  ; XREF OUT: 0x08066FBF:byte_8066FBF
  08033164  A042              CMP     R0, R4
  08033166  6EDB              BLT     loc_8033246  ; XREF OUT: 0x08033246:loc_8033246
  08033168  3068              LDR     R0, [R6]; unk_8066F14  ; XREF OUT: 0x08066F14:unk_8066F14, 0x08066FA4:off_8066FA4
  0803316A  215C              LDRB    R1, [R4,R0]
  0803316C  01F0F001          AND.W   R1, R1, #0xF0
  08033170  3029              CMP     R1, #0x30 ; '0'
  08033172  05D0              BEQ     loc_8033180  ; XREF OUT: 0x08033180:loc_8033180
  08033174  3169              LDR     R1, [R6,#(off_8066FB4 - 0x8066FA4)]; byte_20013464  ; XREF OUT: 0x08066FB4:off_8066FB4, 0x20013464:byte_20013464
  08033176  01F81440          STRB.W  R4, [R1,R4,LSL#1]
  0803317A  01EB4401          ADD.W   R1, R1, R4,LSL#1
  0803317E  4C70              STRB    R4, [R1,#1]
loc_8033180:
  ; XREF IN: 0x08033172(Code_Near_Jump)
  08033180  215C              LDRB    R1, [R4,R0]
  08033182  01F0F001          AND.W   R1, R1, #0xF0
  08033186  2029              CMP     R1, #0x20 ; ' '
  08033188  0ED0              BEQ     loc_80331A8  ; XREF OUT: 0x080331A8:loc_80331A8
  0803318A  3029              CMP     R1, #0x30 ; '0'
  0803318C  12D0              BEQ     loc_80331B4  ; XREF OUT: 0x080331B4:loc_80331B4
  0803318E  4029              CMP     R1, #0x40 ; '@'
  08033190  27D0              BEQ     loc_80331E2  ; XREF OUT: 0x080331E2:loc_80331E2
  08033192  5029              CMP     R1, #0x50 ; 'P'
  08033194  36D0              BEQ     loc_8033204  ; XREF OUT: 0x08033204:loc_8033204
  08033196  6029              CMP     R1, #0x60 ; '`'
  08033198  38D0              BEQ     loc_803320C  ; XREF OUT: 0x0803320C:loc_803320C
  0803319A  7029              CMP     R1, #0x70 ; 'p'
  0803319C  3BD0              BEQ     loc_8033216  ; XREF OUT: 0x08033216:loc_8033216
  0803319E  9029              CMP     R1, #0x90
  080331A0  42D0              BEQ     loc_8033228  ; XREF OUT: 0x08033228:loc_8033228
  080331A2  A029              CMP     R1, #0xA0
  080331A4  45D0              BEQ     loc_8033232  ; XREF OUT: 0x08033232:loc_8033232
  080331A6  DAE7              B       loc_803315E  ; XREF OUT: 0x0803315E:loc_803315E
loc_80331A8:
  ; XREF IN: 0x08033188(Code_Near_Jump)
  080331A8  7069              LDR     R0, [R6,#(off_8066FB8 - 0x8066FA4)]; off_8066F70  ; XREF OUT: 0x08066F70:off_8066F70, 0x08066FB8:off_8066FB8
  080331AA  50F82400          LDR.W   R0, [R0,R4,LSL#2]
  080331AE  0021              MOVS    R1, #0
loc_80331B0:
  ; XREF IN: 0x0803320A(Code_Near_Jump)
  080331B0  0170              STRB    R1, [R0]
  080331B2  D4E7              B       loc_803315E  ; XREF OUT: 0x0803315E:loc_803315E
loc_80331B4:
  ; XREF IN: 0x0803318C(Code_Near_Jump)
  080331B4  7169              LDR     R1, [R6,#(off_8066FB8 - 0x8066FA4)]; off_8066F70  ; XREF OUT: 0x08066F70:off_8066F70, 0x08066FB8:off_8066FB8
  080331B6  51F82410          LDR.W   R1, [R1,R4,LSL#2]
  080331BA  225C              LDRB    R2, [R4,R0]
  080331BC  5208              LSRS    R2, R2, #1
  080331BE  02F00102          AND.W   R2, R2, #1
  080331C2  8A71              STRB    R2, [R1,#6]
  080331C4  205C              LDRB    R0, [R4,R0]
  080331C6  0622              MOVS    R2, #6
  080331C8  1042              TST     R0, R2
  080331CA  C8D0              BEQ     loc_803315E  ; XREF OUT: 0x0803315E:loc_803315E
  080331CC  7068              LDR     R0, [R6,#(off_8066FA8 - 0x8066FA4)]; unk_8066F60  ; XREF OUT: 0x08066F60:unk_8066F60, 0x08066FA8:off_8066FA8
  080331CE  50F82400          LDR.W   R0, [R0,R4,LSL#2]
  080331D2  C068              LDR     R0, [R0,#0xC]
  080331D4  3B18              ADDS    R3, R7, R0
  080331D6  05F10C02          ADD.W   R2, R5, #0xC
  080331DA  2046              MOV     R0, R4
  080331DC  00F058F9          BL      sub_8033490  ; XREF OUT: 0x08033490:sub_8033490
  080331E0  BDE7              B       loc_803315E  ; XREF OUT: 0x0803315E:loc_803315E
loc_80331E2:
  ; XREF IN: 0x08033190(Code_Near_Jump)
  080331E2  7169              LDR     R1, [R6,#(off_8066FB8 - 0x8066FA4)]; off_8066F70  ; XREF OUT: 0x08066F70:off_8066F70, 0x08066FB8:off_8066FB8
  080331E4  51F82420          LDR.W   R2, [R1,R4,LSL#2]
  080331E8  1023              MOVS    R3, #0x10
  080331EA  9371              STRB    R3, [R2,#6]
  080331EC  205C              LDRB    R0, [R4,R0]
  080331EE  8007              LSLS    R0, R0, #0x1E
  080331F0  B5D5              BPL     loc_803315E  ; XREF OUT: 0x0803315E:loc_803315E
  080331F2  7068              LDR     R0, [R6,#(off_8066FA8 - 0x8066FA4)]; unk_8066F60  ; XREF OUT: 0x08066F60:unk_8066F60, 0x08066FA8:off_8066FA8
  080331F4  50F82420          LDR.W   R2, [R0,R4,LSL#2]
  080331F8  51F82410          LDR.W   R1, [R1,R4,LSL#2]
  080331FC  2046              MOV     R0, R4
  080331FE  0DF0D9FC          BL      sub_8040BB4  ; XREF OUT: 0x08040BB4:sub_8040BB4
  08033202  ACE7              B       loc_803315E  ; XREF OUT: 0x0803315E:loc_803315E
loc_8033204:
  ; XREF IN: 0x08033194(Code_Near_Jump)
  08033204  00F028F8          BL      sub_8033258  ; XREF OUT: 0x08033258:sub_8033258
  08033208  0978              LDRB    R1, [R1]
  0803320A  D1E7              B       loc_80331B0  ; XREF OUT: 0x080331B0:loc_80331B0
loc_803320C:
  ; XREF IN: 0x08033198(Code_Near_Jump)
  0803320C  00F024F8          BL      sub_8033258  ; XREF OUT: 0x08033258:sub_8033258
  08033210  0968              LDR     R1, [R1]
loc_8033212:
  ; XREF IN: 0x08033230(Code_Near_Jump)
  08033212  0160              STR     R1, [R0]
  08033214  A3E7              B       loc_803315E  ; XREF OUT: 0x0803315E:loc_803315E
loc_8033216:
  ; XREF IN: 0x0803319C(Code_Near_Jump)
  08033216  7169              LDR     R1, [R6,#(off_8066FB8 - 0x8066FA4)]; off_8066F70  ; XREF OUT: 0x08066F70:off_8066F70, 0x08066FB8:off_8066FB8
  08033218  51F82400          LDR.W   R0, [R1,R4,LSL#2]
  0803321C  0022              MOVS    R2, #0
  0803321E  0280              STRH    R2, [R0]
  08033220  51F82400          LDR.W   R0, [R1,R4,LSL#2]
  08033224  4280              STRH    R2, [R0,#2]
  08033226  9AE7              B       loc_803315E  ; XREF OUT: 0x0803315E:loc_803315E
loc_8033228:
  ; XREF IN: 0x080331A0(Code_Near_Jump)
  08033228  7069              LDR     R0, [R6,#(off_8066FB8 - 0x8066FA4)]; off_8066F70  ; XREF OUT: 0x08066F70:off_8066F70, 0x08066FB8:off_8066FB8
  0803322A  50F82400          LDR.W   R0, [R0,R4,LSL#2]
  0803322E  0021              MOVS    R1, #0
  08033230  EFE7              B       loc_8033212  ; XREF OUT: 0x08033212:loc_8033212
loc_8033232:
  ; XREF IN: 0x080331A4(Code_Near_Jump)
  08033232  7069              LDR     R0, [R6,#(off_8066FB8 - 0x8066FA4)]; off_8066F70  ; XREF OUT: 0x08066F70:off_8066F70, 0x08066FB8:off_8066FB8
  08033234  50F82410          LDR.W   R1, [R0,R4,LSL#2]
  08033238  7068              LDR     R0, [R6,#(off_8066FA8 - 0x8066FA4)]; unk_8066F60  ; XREF OUT: 0x08066F60:unk_8066F60, 0x08066FA8:off_8066FA8
  0803323A  50F82400          LDR.W   R0, [R0,R4,LSL#2]
  0803323E  4268              LDR     R2, [R0,#4]
  08033240  0A60              STR     R2, [R1]
  08033242  0123              MOVS    R3, #1
  08033244  83E7              B       loc_803314E  ; XREF OUT: 0x0803314E:loc_803314E
loc_8033246:
  ; XREF IN: 0x08033166(Code_Near_Jump)
  08033246  0DF0EFFC          BL      sub_8040C28  ; XREF OUT: 0x08040C28:sub_8040C28
  0803324A  0020              MOVS    R0, #0
  0803324C  E870              STRB    R0, [R5,#(dword_20013440+3 - 0x20013440)]  ; XREF OUT: 0x20013443
  0803324E  0DF014FD          BL      sub_8040C7A  ; XREF OUT: 0x08040C7A:sub_8040C7A
loc_8033252:
  ; XREF IN: 0x0803313A(Code_Near_Jump)
  08033252  4046              MOV     R0, R8
  08033254  BDE8F081          POP.W   {R4-R8,PC}
