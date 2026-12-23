; ============================================================================
; Function: sub_806011C
; Address:  0x0806011C - 0x08060180 (size=100 bytes, chunks=1)
; Callers (1):
;   <- 0x0805FF76 (sub_805FE70) [Code_Near_Call]
; Callees (2):
;   -> 0x08060710 (sub_8060710) [Code_Near_Jump]
;   -> 0x080601D0 (sub_8060180) [Code_Near_Jump]
; ============================================================================

sub_806011C:
  ; XREF IN: 0x0805FF76(Code_Near_Call)
  0806011C  30B4              PUSH    {R4,R5}
  0806011E  9478              LDRB    R4, [R2,#2]
  08060120  012C              CMP     R4, #1
  08060122  02D0              BEQ     loc_806012A  ; XREF OUT: 0x0806012A:loc_806012A
  08060124  022C              CMP     R4, #2
  08060126  11D0              BEQ     loc_806014C  ; XREF OUT: 0x0806014C:loc_806014C
  08060128  12E0              B       loc_8060150  ; XREF OUT: 0x08060150:loc_8060150
loc_806012A:
  ; XREF IN: 0x08060122(Code_Near_Jump)
  0806012A  DFF8844A          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x08060BB0:off_8060BB0, 0x20001044:unk_20001044
  0806012E  94F89840          LDRB.W  R4, [R4,#(byte_200010DC - 0x20001044)]  ; XREF OUT: 0x200010DC:byte_200010DC
  08060132  0A2C              CMP     R4, #0xA
  08060134  0AD1              BNE     loc_806014C  ; XREF OUT: 0x0806014C:loc_806014C
  08060136  00F16704          ADD.W   R4, R0, #0x67 ; 'g'
  0806013A  E4B2              UXTB    R4, R4
  0806013C  2F2C              CMP     R4, #0x2F ; '/'
  0806013E  3CBF              ITT CC
  08060140  A1F13904          SUBCC.W R4, R1, #0x39 ; '9'
  08060144  192C              CMPCC   R4, #0x19
  08060146  0AD3              BCC     loc_806015E  ; XREF OUT: 0x0806015E:loc_806015E
  08060148  4424              MOVS    R4, #0x44 ; 'D'
  0806014A  13E0              B       loc_8060174  ; XREF OUT: 0x08060174:loc_8060174
loc_806014C:
  ; XREF IN: 0x08060126(Code_Near_Jump), 0x08060134(Code_Near_Jump)
  0806014C  3024              MOVS    R4, #0x30 ; '0'
  0806014E  11E0              B       loc_8060174  ; XREF OUT: 0x08060174:loc_8060174
loc_8060150:
  ; XREF IN: 0x08060128(Code_Near_Jump)
  08060150  DFF85C4A          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x08060BB0:off_8060BB0, 0x20001044:unk_20001044
  08060154  94F89850          LDRB.W  R5, [R4,#(byte_200010DC - 0x20001044)]  ; XREF OUT: 0x200010DC:byte_200010DC
  08060158  1DB1              CBZ     R5, loc_8060162  ; XREF OUT: 0x08060162:loc_8060162
  0806015A  032D              CMP     R5, #3
  0806015C  04D0              BEQ     loc_8060168  ; XREF OUT: 0x08060168:loc_8060168
loc_806015E:
  ; XREF IN: 0x08060146(Code_Near_Jump)
  0806015E  5824              MOVS    R4, #0x58 ; 'X'
  08060160  08E0              B       loc_8060174  ; XREF OUT: 0x08060174:loc_8060174
loc_8060162:
  ; XREF IN: 0x08060158(Code_Near_Jump)
  08060162  94F8B240          LDRB.W  R4, [R4,#(byte_200010F6 - 0x20001044)]  ; XREF OUT: 0x200010F6:byte_200010F6
  08060166  01E0              B       loc_806016C  ; XREF OUT: 0x0806016C:loc_806016C
loc_8060168:
  ; XREF IN: 0x0806015C(Code_Near_Jump)
  08060168  94F8BC40          LDRB.W  R4, [R4,#(byte_20001100 - 0x20001044)]  ; XREF OUT: 0x20001100:byte_20001100
loc_806016C:
  ; XREF IN: 0x08060166(Code_Near_Jump)
  0806016C  002C              CMP     R4, #0
  0806016E  0CBF              ITE EQ
  08060170  6224              MOVEQ   R4, #0x62 ; 'b'
  08060172  5A24              MOVNE   R4, #0x5A ; 'Z'
loc_8060174:
  ; XREF IN: 0x0806014A(Code_Near_Jump), 0x0806014E(Code_Near_Jump), 0x08060160(Code_Near_Jump)
  08060174  A142              CMP     R1, R4
  08060176  3CBF              ITT CC
  08060178  30BC              POPCC   {R4,R5}
  0806017A  00F0C9BA          BCC.W   sub_8060710  ; XREF OUT: 0x08060710:sub_8060710
  0806017E  27E0              B       loc_80601D0  ; XREF OUT: 0x080601D0:loc_80601D0
