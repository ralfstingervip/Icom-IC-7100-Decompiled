; ============================================================================
; Function: sub_8066FC0
; Address:  0x08066FC0 - 0x0806704E (size=142 bytes, chunks=1)
; Callees (4):
;   -> 0x080333F0 (sub_80333F0) [Code_Near_Call]
;   -> 0x08033266 (sub_8033266) [Code_Near_Call]
;   -> 0x08040E68 (sub_8040E68) [Code_Near_Call]
;   -> 0x08040C7A (sub_8040C7A) [Code_Near_Call]
; ============================================================================

sub_8066FC0:
  ; XREF IN: 0x08040EB8(Data_Offset)
  08066FC0  2DE9F047          PUSH.W  {R4-R10,LR}
  08066FC4  224D              LDR     R5, =dword_20013440  ; XREF OUT: 0x08067050:off_8067050, 0x20013440:dword_20013440
  08066FC6  6879              LDRB    R0, [R5,#(word_20013444+1 - 0x20013440)]  ; XREF OUT: 0x20013445
  08066FC8  0028              CMP     R0, #0
  08066FCA  3ED1              BNE     locret_806704A  ; XREF OUT: 0x0806704A:locret_806704A
  08066FCC  E878              LDRB    R0, [R5,#(dword_20013440+3 - 0x20013440)]  ; XREF OUT: 0x20013443
  08066FCE  0028              CMP     R0, #0
  08066FD0  3BD1              BNE     locret_806704A  ; XREF OUT: 0x0806704A:locret_806704A
  08066FD2  6C89              LDRH    R4, [R5,#(word_2001344A - 0x20013440)]  ; XREF OUT: 0x2001344A:word_2001344A
  08066FD4  DFF87C80          LDR.W   R8, =off_8066FA4  ; XREF OUT: 0x08066FA4:off_8066FA4, 0x08067054:off_8067054
  08066FD8  D8F81490          LDR.W   R9, [R8,#(off_8066FB8 - 0x8066FA4)]; off_8066F70  ; XREF OUT: 0x08066F70:off_8066F70, 0x08066FB8:off_8066FB8
  08066FDC  59F82460          LDR.W   R6, [R9,R4,LSL#2]
  08066FE0  D8F804A0          LDR.W   R10, [R8,#(off_8066FA8 - 0x8066FA4)]; unk_8066F60  ; XREF OUT: 0x08066F60:unk_8066F60, 0x08066FA8:off_8066FA8
  08066FE4  5AF82470          LDR.W   R7, [R10,R4,LSL#2]
  08066FE8  CCF702FA          BL      sub_80333F0  ; XREF OUT: 0x080333F0:sub_80333F0
  08066FEC  1020              MOVS    R0, #0x10
  08066FEE  B071              STRB    R0, [R6,#6]
  08066FF0  E0B2              UXTB    R0, R4
  08066FF2  CCF738F9          BL      sub_8033266  ; XREF OUT: 0x08033266:sub_8033266
  08066FF6  0020              MOVS    R0, #0
  08066FF8  2870              STRB    R0, [R5]  ; XREF OUT: 0x20013440:dword_20013440
  08066FFA  0120              MOVS    R0, #1
  08066FFC  E871              STRB    R0, [R5,#(byte_20013447 - 0x20013440)]  ; XREF OUT: 0x20013447:byte_20013447
  08066FFE  0020              MOVS    R0, #0
  08067000  2871              STRB    R0, [R5,#(word_20013444 - 0x20013440)]  ; XREF OUT: 0x20013444:word_20013444
  08067002  FF20              MOVS    R0, #0xFF
  08067004  6872              STRB    R0, [R5,#(byte_20013449 - 0x20013440)]  ; XREF OUT: 0x20013449:byte_20013449
  08067006  0020              MOVS    R0, #0
  08067008  6881              STRH    R0, [R5,#(word_2001344A - 0x20013440)]  ; XREF OUT: 0x2001344A:word_2001344A
  0806700A  F07A              LDRB    R0, [R6,#0xB]
  0806700C  20B1              CBZ     R0, loc_8067018  ; XREF OUT: 0x08067018:loc_8067018
  0806700E  401E              SUBS    R0, R0, #1
  08067010  F072              STRB    R0, [R6,#0xB]
  08067012  3A46              MOV     R2, R7
  08067014  3146              MOV     R1, R6
  08067016  13E0              B       loc_8067040  ; XREF OUT: 0x08067040:loc_8067040
loc_8067018:
  ; XREF IN: 0x0806700C(Code_Near_Jump)
  08067018  3869              LDR     R0, [R7,#0x10]
  0806701A  A0B1              CBZ     R0, loc_8067046  ; XREF OUT: 0x08067046:loc_8067046
  0806701C  59F82000          LDR.W   R0, [R9,R0,LSL#2]
  08067020  0021              MOVS    R1, #0
  08067022  0170              STRB    R1, [R0]
  08067024  3869              LDR     R0, [R7,#0x10]
  08067026  D8F81010          LDR.W   R1, [R8,#(off_8066FB4 - 0x8066FA4)]; byte_20013464  ; XREF OUT: 0x08066FB4:off_8066FB4, 0x20013464:byte_20013464
  0806702A  11F81040          LDRB.W  R4, [R1,R0,LSL#1]
  0806702E  8442              CMP     R4, R0
  08067030  09D0              BEQ     loc_8067046  ; XREF OUT: 0x08067046:loc_8067046
  08067032  2046              MOV     R0, R4
  08067034  CCF717F9          BL      sub_8033266  ; XREF OUT: 0x08033266:sub_8033266
  08067038  5AF82420          LDR.W   R2, [R10,R4,LSL#2]
  0806703C  59F82410          LDR.W   R1, [R9,R4,LSL#2]
loc_8067040:
  ; XREF IN: 0x08067016(Code_Near_Jump)
  08067040  2046              MOV     R0, R4
  08067042  D9F711FF          BL      sub_8040E68  ; XREF OUT: 0x08040E68:sub_8040E68
loc_8067046:
  ; XREF IN: 0x0806701A(Code_Near_Jump), 0x08067030(Code_Near_Jump)
  08067046  D9F718FE          BL      sub_8040C7A  ; XREF OUT: 0x08040C7A:sub_8040C7A
locret_806704A:
  ; XREF IN: 0x08066FCA(Code_Near_Jump), 0x08066FD0(Code_Near_Jump)
  0806704A  BDE8F087          POP.W   {R4-R10,PC}
