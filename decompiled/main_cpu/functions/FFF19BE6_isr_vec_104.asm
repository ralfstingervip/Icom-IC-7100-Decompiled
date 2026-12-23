; ============================================================================
; Function: isr_vec_104
; Address:  0xFFF19BE6 - 0xFFF19D51 (size=363 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF001A0 (non-func) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF7BCA1 (sub_FFF7BCA1) [Code_Near_Call]
;   -> 0xFFF7BB78 (sub_FFF7BB78) [Code_Near_Call]
;   -> 0xFFF19D51 (sub_FFF19D51) [Code_Near_Call]
; ============================================================================

isr_vec_104:
  ; XREF IN: 0xFFF001A0(Code_Near_Jump)
  FFF19BE6  6E67              pushm   r6-r7
  FFF19BE8  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF19BED  5E518C08          movu.w  1118h[r5], r1
  FFF19BF1  FB426C2D0000      mov.l   #byte_2D6C, r4  ; XREF OUT: 0x00002D6C:byte_2D6C
  FFF19BF7  D341              mov.w   r1, [r4]
  FFF19BF9  F5506C            btst    #0, 6Ch[r5].b
  FFF19BFC  17                beq.s   loc_FFF19C03  ; XREF OUT: 0xFFF19C03:loc_FFF19C03
  FFF19BFD  F1586C            bclr    #0, 6Ch[r5].b
  FFF19C00  384B01            bra.w   loc_FFF19D4B  ; XREF OUT: 0xFFF19D4B:loc_FFF19D4B
loc_FFF19C03:
  ; XREF IN: 0xFFF19BFC(Code_Near_Jump)
  FFF19C03  FB5281B90000      mov.l   #byte_B981, r5  ; XREF OUT: 0x0000B981:byte_B981
  FFF19C09  F451              btst    #1, [r5].b
  FFF19C0B  3B4301            bne.w   loc_FFF19D4E  ; XREF OUT: 0xFFF19D4E:loc_FFF19D4E
  FFF19C0E  05932006          bsr.a   sub_FFF7BCA1  ; XREF OUT: 0xFFF7BCA1:sub_FFF7BCA1
  FFF19C12  EF27              mov.l   r2, r7
  FFF19C14  EF16              mov.l   r1, r6
  FFF19C16  FB12CDCCCCCC      mov.l   #-33333333h, r1
  FFF19C1C  FB22CCCCAC40      mov.l   #40ACCCCCh, r2
  FFF19C22  EF74              mov.l   r7, r4
  FFF19C24  EF63              mov.l   r6, r3
  FFF19C26  05521F06          bsr.a   sub_FFF7BB78  ; XREF OUT: 0xFFF7BB78:sub_FFF7BB78
  FFF19C2A  6101              cmp     #0, r1
  FFF19C2C  2018              beq.b   loc_FFF19C44  ; XREF OUT: 0xFFF19C44:loc_FFF19C44
  FFF19C2E  6603              mov.l   #0, r3
  FFF19C30  FB420001B840      mov.l   #40B80100h, r4
  FFF19C36  EF72              mov.l   r7, r2
  FFF19C38  EF61              mov.l   r6, r1
  FFF19C3A  053E1F06          bsr.a   sub_FFF7BB78  ; XREF OUT: 0xFFF7BB78:sub_FFF7BB78
  FFF19C3E  6602              mov.l   #0, r2
  FFF19C40  6101              cmp     #0, r1
  FFF19C42  2164              bne.b   loc_FFF19CA6  ; XREF OUT: 0xFFF19CA6:loc_FFF19CA6
loc_FFF19C44:
  ; XREF IN: 0xFFF19C2C(Code_Near_Jump)
  FFF19C44  6601              mov.l   #0, r1
  FFF19C46  FB220000B840      mov.l   #40B80000h, r2
  FFF19C4C  EF74              mov.l   r7, r4
  FFF19C4E  EF63              mov.l   r6, r3
  FFF19C50  05281F06          bsr.a   sub_FFF7BB78  ; XREF OUT: 0xFFF7BB78:sub_FFF7BB78
  FFF19C54  6101              cmp     #0, r1
  FFF19C56  201C              beq.b   loc_FFF19C72  ; XREF OUT: 0xFFF19C72:loc_FFF19C72
  FFF19C58  FB32CDCCCCCC      mov.l   #-33333333h, r3
  FFF19C5E  FB424CCDC040      mov.l   #40C0CD4Ch, r4
  FFF19C64  EF72              mov.l   r7, r2
  FFF19C66  EF61              mov.l   r6, r1
  FFF19C68  05101F06          bsr.a   sub_FFF7BB78  ; XREF OUT: 0xFFF7BB78:sub_FFF7BB78
  FFF19C6C  6612              mov.l   #1, r2
  FFF19C6E  6101              cmp     #0, r1
  FFF19C70  2136              bne.b   loc_FFF19CA6  ; XREF OUT: 0xFFF19CA6:loc_FFF19CA6
loc_FFF19C72:
  ; XREF IN: 0xFFF19C56(Code_Near_Jump)
  FFF19C72  FB129A999999      mov.l   #-66666666h, r1
  FFF19C78  FB229999C540      mov.l   #40C59999h, r2
  FFF19C7E  EF74              mov.l   r7, r4
  FFF19C80  EF63              mov.l   r6, r3
  FFF19C82  05F61E06          bsr.a   sub_FFF7BB78  ; XREF OUT: 0xFFF7BB78:sub_FFF7BB78
  FFF19C86  6101              cmp     #0, r1
  FFF19C88  3AC300            beq.w   loc_FFF19D4B  ; XREF OUT: 0xFFF19D4B:loc_FFF19D4B
  FFF19C8B  FB3266666666      mov.l   #66666666h, r3
  FFF19C91  FB42E666CA40      mov.l   #40CA66E6h, r4
  FFF19C97  EF72              mov.l   r7, r2
  FFF19C99  EF61              mov.l   r6, r1
  FFF19C9B  05DD1E06          bsr.a   sub_FFF7BB78  ; XREF OUT: 0xFFF7BB78:sub_FFF7BB78
  FFF19C9F  6101              cmp     #0, r1
  FFF19CA1  3AAA00            beq.w   loc_FFF19D4B  ; XREF OUT: 0xFFF19D4B:loc_FFF19D4B
  FFF19CA4  6622              mov.l   #2, r2
loc_FFF19CA6:
  ; XREF IN: 0xFFF19C42(Code_Near_Jump), 0xFFF19C70(Code_Near_Jump)
  FFF19CA6  FB524EAA0000      mov.l   #byte_AA4E, r5  ; XREF OUT: 0x0000AA4E:byte_AA4E
  FFF19CAC  FBF281B90000      mov.l   #byte_B981, r15  ; XREF OUT: 0x0000B981:byte_B981
  FFF19CB2  C352              mov.b   r2, [r5]
  FFF19CB4  F4F0              btst    #0, [r15].b
  FFF19CB6  FCDB52            scgeu.l r5
  FFF19CB9  6105              cmp     #0, r5
  FFF19CBB  2140              bne.b   loc_FFF19CFB  ; XREF OUT: 0xFFF19CFB:loc_FFF19CFB
  FFF19CBD  6102              cmp     #0, r2
  FFF19CBF  2111              bne.b   loc_FFF19CD0  ; XREF OUT: 0xFFF19CD0:loc_FFF19CD0
  FFF19CC1  FB324BAA0000      mov.l   #byte_AA4B, r3  ; XREF OUT: 0x0000AA4B:byte_AA4B
  FFF19CC7  5835              movu.b  [r3], r5
  FFF19CC9  6215              add     #1, r5
  FFF19CCB  C335              mov.b   r5, [r3]
  FFF19CCD  3F6702            rtsd    #8, r6-r7
loc_FFF19CD0:
  ; XREF IN: 0xFFF19CBF(Code_Near_Jump)
  FFF19CD0  6122              cmp     #2, r2
  FFF19CD2  2179              bne.b   loc_FFF19D4B  ; XREF OUT: 0xFFF19D4B:loc_FFF19D4B
  FFF19CD4  FB324BAA0000      mov.l   #byte_AA4B, r3  ; XREF OUT: 0x0000AA4B:byte_AA4B
  FFF19CDA  5835              movu.b  [r3], r5
  FFF19CDC  6135              cmp     #3, r5
  FFF19CDE  296D              blt.b   loc_FFF19D4B  ; XREF OUT: 0xFFF19D4B:loc_FFF19D4B
  FFF19CE0  6185              cmp     #8, r5
  FFF19CE2  2A69              bgt.b   loc_FFF19D4B  ; XREF OUT: 0xFFF19D4B:loc_FFF19D4B
  FFF19CE4  6605              mov.l   #0, r5
  FFF19CE6  FB124DAA0000      mov.l   #byte_AA4D, r1  ; XREF OUT: 0x0000AA4D:byte_AA4D
  FFF19CEC  FB224CAA0000      mov.l   #byte_AA4C, r2  ; XREF OUT: 0x0000AA4C:byte_AA4C
  FFF19CF2  C315              mov.b   r5, [r1]
  FFF19CF4  C325              mov.b   r5, [r2]
  FFF19CF6  F0F0              bset    #0, [r15].b
  FFF19CF8  3F6702            rtsd    #8, r6-r7
loc_FFF19CFB:
  ; XREF IN: 0xFFF19CBB(Code_Near_Jump)
  FFF19CFB  6102              cmp     #0, r2
  FFF19CFD  15                beq.s   loc_FFF19D02  ; XREF OUT: 0xFFF19D02:loc_FFF19D02
  FFF19CFE  6112              cmp     #1, r2
  FFF19D00  214B              bne.b   loc_FFF19D4B  ; XREF OUT: 0xFFF19D4B:loc_FFF19D4B
loc_FFF19D02:
  ; XREF IN: 0xFFF19CFD(Code_Near_Jump)
  FFF19D02  FB124DAA0000      mov.l   #byte_AA4D, r1  ; XREF OUT: 0x0000AA4D:byte_AA4D
  FFF19D08  5814              movu.b  [r1], r4
  FFF19D0A  FB32642D0000      mov.l   #byte_2D64, r3  ; XREF OUT: 0x00002D64:byte_2D64
  FFF19D10  FED435            movu.w  [r4, r3], r5
  FFF19D13  6C15              shll    #1, r5
  FFF19D15  5725              or      r2, r5
  FFF19D17  FB224CAA0000      mov.l   #byte_AA4C, r2  ; XREF OUT: 0x0000AA4C:byte_AA4C
  FFF19D1D  FE1435            mov.w   r5, [r4, r3]
  FFF19D20  5825              movu.b  [r2], r5
  FFF19D22  6215              add     #1, r5
  FFF19D24  C325              mov.b   r5, [r2]
  FFF19D26  5B55              movu.b  r5, r5
  FFF19D28  6134              cmp     #3, r4
  FFF19D2A  2113              bne.b   loc_FFF19D3D  ; XREF OUT: 0xFFF19D3D:loc_FFF19D3D
  FFF19D2C  6195              cmp     #9, r5
  FFF19D2E  210F              bne.b   loc_FFF19D3D  ; XREF OUT: 0xFFF19D3D:loc_FFF19D3D
  FFF19D30  B8BD              movu.w  6[r3], r5
  FFF19D32  F0F1              bset    #1, [r15].b
  FFF19D34  6C15              shll    #1, r5
  FFF19D36  90BD              mov.w   r5, 6[r3]
  FFF19D38  F0F8              bclr    #0, [r15].b
  FFF19D3A  3F6702            rtsd    #8, r6-r7
loc_FFF19D3D:
  ; XREF IN: 0xFFF19D2A(Code_Near_Jump), 0xFFF19D2E(Code_Near_Jump)
  FFF19D3D  61A5              cmp     #0Ah, r5
  FFF19D3F  210F              bne.b   loc_FFF19D4E  ; XREF OUT: 0xFFF19D4E:loc_FFF19D4E
  FFF19D41  6214              add     #1, r4
  FFF19D43  C314              mov.b   r4, [r1]
  FFF19D45  F82400            mov.b   #0, [r2]
  FFF19D48  3F6702            rtsd    #8, r6-r7
loc_FFF19D4B:
  ; XREF IN: 0xFFF19C00(Code_Near_Jump), 0xFFF19C88(Code_Near_Jump), 0xFFF19CA1(Code_Near_Jump), 0xFFF19CD2(Code_Near_Jump), 0xFFF19CDE(Code_Near_Jump), 0xFFF19CE2(Code_Near_Jump), 0xFFF19D00(Code_Near_Jump)
  FFF19D4B  390600            bsr.w   sub_FFF19D51  ; XREF OUT: 0xFFF19D51:sub_FFF19D51
loc_FFF19D4E:
  ; XREF IN: 0xFFF19C0B(Code_Near_Jump), 0xFFF19D3F(Code_Near_Jump)
  FFF19D4E  3F6702            rtsd    #8, r6-r7
