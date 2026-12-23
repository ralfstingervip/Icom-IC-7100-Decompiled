; ============================================================================
; Function: sub_805C4E0
; Address:  0x0805C4E0 - 0x0805C622 (size=322 bytes, chunks=1)
; Callers (1):
;   <- 0x0804063A (sub_804054E) [Code_Near_Call]
; Callees (6):
;   -> 0x0802EFF2 (sub_802EFF2) [Code_Near_Call]
;   -> 0x0803AC5C (sub_803AC5C) [Code_Near_Call]
;   -> 0x0803C038 (sub_803C038) [Code_Near_Call]
;   -> 0x080403BE (sub_80403BE) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x0802F002 (sub_802F002) [Code_Near_Call]
; ============================================================================

sub_805C4E0:
  ; XREF IN: 0x0804063A(Code_Near_Call), 0x080408F4(Data_Offset)
  0805C4E0  F0B5              PUSH    {R4-R7,LR}
  0805C4E2  83B0              SUB     SP, SP, #0xC
  0805C4E4  DFF8544A          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x0805CF3C:off_805CF3C, 0x20001044:unk_20001044
  0805C4E8  94F84F22          LDRB.W  R2, [R4,#(byte_20001293 - 0x20001044)]  ; XREF OUT: 0x20001293:byte_20001293
  0805C4EC  8821              MOVS    R1, #0x88
  0805C4EE  0020              MOVS    R0, #0
  0805C4F0  D2F77FFD          BL      sub_802EFF2  ; XREF OUT: 0x0802EFF2:sub_802EFF2
  0805C4F4  0546              MOV     R5, R0
  0805C4F6  0620              MOVS    R0, #6
  0805C4F8  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  0805C4FC  0320              MOVS    R0, #3
  0805C4FE  8DF80500          STRB.W  R0, [SP,#0x20+var_1B]
  0805C502  BE20              MOVS    R0, #0xBE
  0805C504  8DF80600          STRB.W  R0, [SP,#0x20+var_1A]
  0805C508  7A20              MOVS    R0, #0x7A ; 'z'
  0805C50A  8DF80700          STRB.W  R0, [SP,#0x20+var_19]
  0805C50E  0122              MOVS    R2, #1
  0805C510  0221              MOVS    R1, #2
  0805C512  01A8              ADD     R0, SP, #0x20+var_1C
  0805C514  DEF7A2FB          BL      sub_803AC5C  ; XREF OUT: 0x0803AC5C:sub_803AC5C
  0805C518  DFF78EFD          BL      sub_803C038  ; XREF OUT: 0x0803C038:sub_803C038
  0805C51C  04F24F20          ADDW    R0, R4, #0x24F
  0805C520  4178              LDRB    R1, [R0,#(byte_20001294 - 0x20001293)]  ; XREF OUT: 0x20001294:byte_20001294
  0805C522  8078              LDRB    R0, [R0,#(byte_20001295 - 0x20001293)]  ; XREF OUT: 0x20001295:byte_20001295
  0805C524  E3F74BFF          BL      sub_80403BE  ; XREF OUT: 0x080403BE:sub_80403BE
  0805C528  DFF8140A          LDR.W   R0, =0x8062CA4  ; XREF OUT: 0x0805CF40:dword_805CF40
  0805C52C  00EB0510          ADD.W   R0, R0, R5,LSL#4
  0805C530  4078              LDRB    R0, [R0,#1]
  0805C532  0028              CMP     R0, #0
  0805C534  18BF              IT NE
  0805C536  0128              CMPNE   R0, #1
  0805C538  04D0              BEQ     loc_805C544  ; XREF OUT: 0x0805C544:loc_805C544
  0805C53A  0228              CMP     R0, #2
  0805C53C  1CBF              ITT NE
  0805C53E  1025              MOVNE   R5, #0x10
  0805C540  8B26              MOVNE   R6, #0x8B
  0805C542  01D1              BNE     loc_805C548  ; XREF OUT: 0x0805C548:loc_805C548
loc_805C544:
  ; XREF IN: 0x0805C538(Code_Near_Jump)
  0805C544  0B25              MOVS    R5, #0xB
  0805C546  9026              MOVS    R6, #0x90
loc_805C548:
  ; XREF IN: 0x0805C542(Code_Near_Jump)
  0805C548  04F21A37          ADDW    R7, R4, #0x31A
  0805C54C  7878              LDRB    R0, [R7,#(byte_2000135F - 0x2000135E)]  ; XREF OUT: 0x2000135F:byte_2000135F
  0805C54E  6528              CMP     R0, #0x65 ; 'e'
  0805C550  1CBF              ITT NE
  0805C552  94F81A03          LDRBNE.W R0, [R4,#(byte_2000135E - 0x20001044)]  ; XREF OUT: 0x2000135E:byte_2000135E
  0805C556  0128              CMPNE   R0, #1
  0805C558  07D1              BNE     loc_805C56A  ; XREF OUT: 0x0805C56A:loc_805C56A
  0805C55A  0120              MOVS    R0, #1
  0805C55C  0090              STR     R0, [SP,#0x20+var_20]
  0805C55E  1B23              MOVS    R3, #0x1B
  0805C560  3246              MOV     R2, R6
  0805C562  0821              MOVS    R1, #8
  0805C564  2846              MOV     R0, R5
  0805C566  D3F73FFB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805C56A:
  ; XREF IN: 0x0805C558(Code_Near_Jump)
  0805C56A  7878              LDRB    R0, [R7,#(byte_2000135F - 0x2000135E)]  ; XREF OUT: 0x2000135F:byte_2000135F
  0805C56C  6628              CMP     R0, #0x66 ; 'f'
  0805C56E  1CBF              ITT NE
  0805C570  94F81A03          LDRBNE.W R0, [R4,#(byte_2000135E - 0x20001044)]  ; XREF OUT: 0x2000135E:byte_2000135E
  0805C574  0228              CMPNE   R0, #2
  0805C576  07D1              BNE     loc_805C588  ; XREF OUT: 0x0805C588:loc_805C588
  0805C578  0120              MOVS    R0, #1
  0805C57A  0090              STR     R0, [SP,#0x20+var_20]
  0805C57C  1B23              MOVS    R3, #0x1B
  0805C57E  3246              MOV     R2, R6
  0805C580  2421              MOVS    R1, #0x24 ; '$'
  0805C582  2846              MOV     R0, R5
  0805C584  D3F730FB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805C588:
  ; XREF IN: 0x0805C576(Code_Near_Jump)
  0805C588  7878              LDRB    R0, [R7,#(byte_2000135F - 0x2000135E)]  ; XREF OUT: 0x2000135F:byte_2000135F
  0805C58A  6728              CMP     R0, #0x67 ; 'g'
  0805C58C  1CBF              ITT NE
  0805C58E  94F81A03          LDRBNE.W R0, [R4,#(byte_2000135E - 0x20001044)]  ; XREF OUT: 0x2000135E:byte_2000135E
  0805C592  0328              CMPNE   R0, #3
  0805C594  07D1              BNE     loc_805C5A6  ; XREF OUT: 0x0805C5A6:loc_805C5A6
  0805C596  0120              MOVS    R0, #1
  0805C598  0090              STR     R0, [SP,#0x20+var_20]
  0805C59A  1B23              MOVS    R3, #0x1B
  0805C59C  3246              MOV     R2, R6
  0805C59E  4021              MOVS    R1, #0x40 ; '@'
  0805C5A0  2846              MOV     R0, R5
  0805C5A2  D3F721FB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805C5A6:
  ; XREF IN: 0x0805C594(Code_Near_Jump)
  0805C5A6  7878              LDRB    R0, [R7,#(byte_2000135F - 0x2000135E)]  ; XREF OUT: 0x2000135F:byte_2000135F
  0805C5A8  6828              CMP     R0, #0x68 ; 'h'
  0805C5AA  1CBF              ITT NE
  0805C5AC  94F81A03          LDRBNE.W R0, [R4,#(byte_2000135E - 0x20001044)]  ; XREF OUT: 0x2000135E:byte_2000135E
  0805C5B0  0428              CMPNE   R0, #4
  0805C5B2  07D1              BNE     loc_805C5C4  ; XREF OUT: 0x0805C5C4:loc_805C5C4
  0805C5B4  0120              MOVS    R0, #1
  0805C5B6  0090              STR     R0, [SP,#0x20+var_20]
  0805C5B8  1B23              MOVS    R3, #0x1B
  0805C5BA  3246              MOV     R2, R6
  0805C5BC  5C21              MOVS    R1, #0x5C ; '\'
  0805C5BE  2846              MOV     R0, R5
  0805C5C0  D3F712FB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805C5C4:
  ; XREF IN: 0x0805C5B2(Code_Near_Jump)
  0805C5C4  7878              LDRB    R0, [R7,#(byte_2000135F - 0x2000135E)]  ; XREF OUT: 0x2000135F:byte_2000135F
  0805C5C6  6928              CMP     R0, #0x69 ; 'i'
  0805C5C8  0BD1              BNE     loc_805C5E2  ; XREF OUT: 0x0805C5E2:loc_805C5E2
  0805C5CA  0120              MOVS    R0, #1
  0805C5CC  0090              STR     R0, [SP,#0x20+var_20]
  0805C5CE  2323              MOVS    R3, #0x23 ; '#'
  0805C5D0  1922              MOVS    R2, #0x19
  0805C5D2  0921              MOVS    R1, #9
  0805C5D4  A420              MOVS    R0, #0xA4
  0805C5D6  D3F707FB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0805C5DA  2723              MOVS    R3, #0x27 ; '''
  0805C5DC  1D22              MOVS    R2, #0x1D
  0805C5DE  0721              MOVS    R1, #7
  0805C5E0  1AE0              B       loc_805C618  ; XREF OUT: 0x0805C618:loc_805C618
loc_805C5E2:
  ; XREF IN: 0x0805C5C8(Code_Near_Jump)
  0805C5E2  6A28              CMP     R0, #0x6A ; 'j'
  0805C5E4  0BD1              BNE     loc_805C5FE  ; XREF OUT: 0x0805C5FE:loc_805C5FE
  0805C5E6  0120              MOVS    R0, #1
  0805C5E8  0090              STR     R0, [SP,#0x20+var_20]
  0805C5EA  2323              MOVS    R3, #0x23 ; '#'
  0805C5EC  1922              MOVS    R2, #0x19
  0805C5EE  3521              MOVS    R1, #0x35 ; '5'
  0805C5F0  A420              MOVS    R0, #0xA4
  0805C5F2  D3F7F9FA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0805C5F6  2723              MOVS    R3, #0x27 ; '''
  0805C5F8  1D22              MOVS    R2, #0x1D
  0805C5FA  3321              MOVS    R1, #0x33 ; '3'
  0805C5FC  0CE0              B       loc_805C618  ; XREF OUT: 0x0805C618:loc_805C618
loc_805C5FE:
  ; XREF IN: 0x0805C5E4(Code_Near_Jump)
  0805C5FE  6B28              CMP     R0, #0x6B ; 'k'
  0805C600  0DD1              BNE     loc_805C61E  ; XREF OUT: 0x0805C61E:loc_805C61E
  0805C602  0120              MOVS    R0, #1
  0805C604  0090              STR     R0, [SP,#0x20+var_20]
  0805C606  1323              MOVS    R3, #0x13
  0805C608  1922              MOVS    R2, #0x19
  0805C60A  6321              MOVS    R1, #0x63 ; 'c'
  0805C60C  A420              MOVS    R0, #0xA4
  0805C60E  D3F7EBFA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0805C612  1723              MOVS    R3, #0x17
  0805C614  1D22              MOVS    R2, #0x1D
  0805C616  6121              MOVS    R1, #0x61 ; 'a'
loc_805C618:
  ; XREF IN: 0x0805C5E0(Code_Near_Jump), 0x0805C5FC(Code_Near_Jump)
  0805C618  A220              MOVS    R0, #0xA2
  0805C61A  D2F7F2FC          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_805C61E:
  ; XREF IN: 0x0805C600(Code_Near_Jump)
  0805C61E  03B0              ADD     SP, SP, #0xC
  0805C620  F0BD              POP     {R4-R7,PC}
