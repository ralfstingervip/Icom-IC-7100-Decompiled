; ============================================================================
; Function: sub_8060180
; Address:  0x08060180 - 0x080601D4 (size=84 bytes, chunks=1)
; Callers (2):
;   <- 0x0805FF84 (sub_805FE70) [Code_Near_Call]
;   <- 0x0806017E (sub_806011C) [Code_Near_Jump]
; Callees (2):
;   -> 0x08060786 (sub_8060786) [Code_Near_Jump]
;   -> 0x08060814 (sub_8060814) [Code_Near_Jump]
; ============================================================================

sub_8060180:
  ; XREF IN: 0x0805FF84(Code_Near_Call)
  08060180  30B4              PUSH    {R4,R5}
  08060182  9478              LDRB    R4, [R2,#2]
  08060184  012C              CMP     R4, #1
  08060186  02D0              BEQ     loc_806018E  ; XREF OUT: 0x0806018E:loc_806018E
  08060188  022C              CMP     R4, #2
  0806018A  08D0              BEQ     loc_806019E  ; XREF OUT: 0x0806019E:loc_806019E
  0806018C  09E0              B       loc_80601A2  ; XREF OUT: 0x080601A2:loc_80601A2
loc_806018E:
  ; XREF IN: 0x08060186(Code_Near_Jump)
  0806018E  DFF8204A          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x08060BB0:off_8060BB0, 0x20001044:unk_20001044
  08060192  94F89840          LDRB.W  R4, [R4,#(byte_200010DC - 0x20001044)]  ; XREF OUT: 0x200010DC:byte_200010DC
  08060196  0A2C              CMP     R4, #0xA
  08060198  08BF              IT EQ
  0806019A  4424              MOVEQ   R4, #0x44 ; 'D'
  0806019C  13D0              BEQ     loc_80601C6  ; XREF OUT: 0x080601C6:loc_80601C6
loc_806019E:
  ; XREF IN: 0x0806018A(Code_Near_Jump)
  0806019E  3024              MOVS    R4, #0x30 ; '0'
  080601A0  11E0              B       loc_80601C6  ; XREF OUT: 0x080601C6:loc_80601C6
loc_80601A2:
  ; XREF IN: 0x0806018C(Code_Near_Jump)
  080601A2  DFF80C4A          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x08060BB0:off_8060BB0, 0x20001044:unk_20001044
  080601A6  94F89850          LDRB.W  R5, [R4,#(byte_200010DC - 0x20001044)]  ; XREF OUT: 0x200010DC:byte_200010DC
  080601AA  1DB1              CBZ     R5, loc_80601B4  ; XREF OUT: 0x080601B4:loc_80601B4
  080601AC  032D              CMP     R5, #3
  080601AE  04D0              BEQ     loc_80601BA  ; XREF OUT: 0x080601BA:loc_80601BA
  080601B0  5824              MOVS    R4, #0x58 ; 'X'
  080601B2  08E0              B       loc_80601C6  ; XREF OUT: 0x080601C6:loc_80601C6
loc_80601B4:
  ; XREF IN: 0x080601AA(Code_Near_Jump)
  080601B4  94F8B240          LDRB.W  R4, [R4,#(byte_200010F6 - 0x20001044)]  ; XREF OUT: 0x200010F6:byte_200010F6
  080601B8  01E0              B       loc_80601BE  ; XREF OUT: 0x080601BE:loc_80601BE
loc_80601BA:
  ; XREF IN: 0x080601AE(Code_Near_Jump)
  080601BA  94F8BC40          LDRB.W  R4, [R4,#(byte_20001100 - 0x20001044)]  ; XREF OUT: 0x20001100:byte_20001100
loc_80601BE:
  ; XREF IN: 0x080601B8(Code_Near_Jump)
  080601BE  002C              CMP     R4, #0
  080601C0  0CBF              ITE EQ
  080601C2  6224              MOVEQ   R4, #0x62 ; 'b'
  080601C4  5A24              MOVNE   R4, #0x5A ; 'Z'
loc_80601C6:
  ; XREF IN: 0x0806019C(Code_Near_Jump), 0x080601A0(Code_Near_Jump), 0x080601B2(Code_Near_Jump)
  080601C6  A142              CMP     R1, R4
  080601C8  3CBF              ITT CC
  080601CA  30BC              POPCC   {R4,R5}
  080601CC  00F0DBBA          BCC.W   sub_8060786  ; XREF OUT: 0x08060786:sub_8060786
loc_80601D0:
  ; XREF IN: 0x0806017E(Code_Near_Jump)
  080601D0  30BC              POP     {R4,R5}
  080601D2  1FE3              B       sub_8060814  ; XREF OUT: 0x08060814:sub_8060814
