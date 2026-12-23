; ============================================================================
; Function: sub_FFF5872F
; Address:  0xFFF5872F - 0xFFF587F0 (size=193 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5866D (sub_FFF5865A) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF58C53 (sub_FFF58C53) [Code_Near_Call]
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Call]
;   -> 0xFFF596E2 (sub_FFF596E2) [Code_Near_Call]
;   -> 0xFFF59733 (sub_FFF59733) [Code_Near_Call]
; ============================================================================

sub_FFF5872F:
  ; XREF IN: 0xFFF5866D(Code_Near_Call)
  FFF5872F  6E6A              pushm   r6-r10
  FFF58731  6080              sub     #8, sp
  FFF58733  EF16              mov.l   r1, r6
  FFF58735  051E0500          bsr.a   sub_FFF58C53  ; XREF OUT: 0xFFF58C53:sub_FFF58C53
  FFF58739  EF17              mov.l   r1, r7
  FFF5873B  EF01              mov.l   sp, r1
  FFF5873D  EF62              mov.l   r6, r2
  FFF5873F  05CBF3FF          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF58743  FB9EFFFF00        mov.l   #byte_FFFF, r9  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF58748  EF9A              mov.l   r9, r10
  FFF5874A  6608              mov.l   #0, r8
  FFF5874C  2E49              bra.b   loc_FFF58795  ; XREF OUT: 0xFFF58795:loc_FFF58795
loc_FFF5874E:
  ; XREF IN: 0xFFF58799(Code_Near_Jump)
  FFF5874E  EF81              mov.l   r8, r1
  FFF58750  EF02              mov.l   sp, r2
  FFF58752  05900F00          bsr.a   sub_FFF596E2  ; XREF OUT: 0xFFF596E2:sub_FFF596E2
  FFF58756  6101              cmp     #0, r1
  FFF58758  213B              bne.b   loc_FFF58793  ; XREF OUT: 0xFFF58793:loc_FFF58793
  FFF5875A  FB5297C70000      mov.l   #byte_C797, r5  ; XREF OUT: 0x0000C797:byte_C797
  FFF58760  FDC184            shll    #1, r8, r4
  FFF58763  4B45              add     r4, r5
  FFF58765  B85B              movu.w  2[r5], r3
  FFF58767  FBF280120000      mov.l   #byte_1280, r15  ; XREF OUT: 0x00001280:byte_1280
  FFF5876D  ECF4              mov.l   [r15], r4
  FFF5876F  EF35              mov.l   r3, r5
  FFF58771  6375              mul     #7, r5
  FFF58773  4B54              add     r5, r4
  FFF58775  B1C5              movu.b  6[r4], r5
  FFF58777  7A75              bclr    #7, r5
  FFF58779  5B55              movu.b  r5, r5
  FFF5877B  755541            cmp     #41h, r5 ; 'A'
  FFF5877E  2012              beq.b   loc_FFF58790  ; XREF OUT: 0xFFF58790:loc_FFF58790
  FFF58780  755520            cmp     #20h, r5 ; ' '
  FFF58783  200D              beq.b   loc_FFF58790  ; XREF OUT: 0xFFF58790:loc_FFF58790
  FFF58785  FB2284120000      mov.l   #byte_1284, r2  ; XREF OUT: 0x00001284:byte_1284
  FFF5878B  EC25              mov.l   [r2], r5
  FFF5878D  FED359            movu.w  [r3, r5], r9
loc_FFF58790:
  ; XREF IN: 0xFFF5877E(Code_Near_Jump), 0xFFF58783(Code_Near_Jump)
  FFF58790  EF8A              mov.l   r8, r10
  FFF58792  09                bra.s   loc_FFF5879B  ; XREF OUT: 0xFFF5879B:loc_FFF5879B
loc_FFF58793:
  ; XREF IN: 0xFFF58758(Code_Near_Jump)
  FFF58793  6218              add     #1, r8
loc_FFF58795:
  ; XREF IN: 0xFFF5874C(Code_Near_Jump)
  FFF58795  5F88              movu.w  r8, r8
  FFF58797  4778              cmp     r7, r8
  FFF58799  29B5              blt.b   loc_FFF5874E  ; XREF OUT: 0xFFF5874E:loc_FFF5874E
loc_FFF5879B:
  ; XREF IN: 0xFFF58792(Code_Near_Jump)
  FFF5879B  76098403          cmp     #384h, r9
  FFF5879F  224C              bgeu.b  loc_FFF587EB  ; XREF OUT: 0xFFF587EB:loc_FFF587EB
loc_FFF587A1:
  ; XREF IN: 0xFFF587C3(Code_Near_Jump), 0xFFF587CD(Code_Near_Jump), 0xFFF587E7(Code_Near_Jump)
  FFF587A1  6218              add     #1, r8
  FFF587A3  5F88              movu.w  r8, r8
  FFF587A5  4778              cmp     r7, r8
  FFF587A7  2844              bge.b   loc_FFF587EB  ; XREF OUT: 0xFFF587EB:loc_FFF587EB
  FFF587A9  FDC184            shll    #1, r8, r4
  FFF587AC  FB5297C70000      mov.l   #byte_C797, r5  ; XREF OUT: 0x0000C797:byte_C797
  FFF587B2  4B45              add     r4, r5
  FFF587B4  FB2284120000      mov.l   #byte_1284, r2  ; XREF OUT: 0x00001284:byte_1284
  FFF587BA  B85E              movu.w  2[r5], r6
  FFF587BC  EC24              mov.l   [r2], r4
  FFF587BE  FED645            movu.w  [r6, r4], r5
  FFF587C1  4795              cmp     r9, r5
  FFF587C3  21DE              bne.b   loc_FFF587A1  ; XREF OUT: 0xFFF587A1:loc_FFF587A1
  FFF587C5  EF61              mov.l   r6, r1
  FFF587C7  056C0F00          bsr.a   sub_FFF59733  ; XREF OUT: 0xFFF59733:sub_FFF59733
  FFF587CB  6101              cmp     #0, r1
  FFF587CD  20D4              beq.b   loc_FFF587A1  ; XREF OUT: 0xFFF587A1:loc_FFF587A1
  FFF587CF  FBF280120000      mov.l   #byte_1280, r15  ; XREF OUT: 0x00001280:byte_1280
  FFF587D5  ECF5              mov.l   [r15], r5
  FFF587D7  EF63              mov.l   r6, r3
  FFF587D9  6373              mul     #7, r3
  FFF587DB  6265              add     #6, r5
  FFF587DD  FEC355            movu.b  [r3, r5], r5
  FFF587E0  755520            cmp     #20h, r5 ; ' '
  FFF587E3  16                beq.s   loc_FFF587E9  ; XREF OUT: 0xFFF587E9:loc_FFF587E9
  FFF587E4  755541            cmp     #41h, r5 ; 'A'
  FFF587E7  21BA              bne.b   loc_FFF587A1  ; XREF OUT: 0xFFF587A1:loc_FFF587A1
loc_FFF587E9:
  ; XREF IN: 0xFFF587E3(Code_Near_Jump)
  FFF587E9  EF8A              mov.l   r8, r10
loc_FFF587EB:
  ; XREF IN: 0xFFF5879F(Code_Near_Jump), 0xFFF587A7(Code_Near_Jump)
  FFF587EB  5FA1              movu.w  r10, r1
  FFF587ED  3F6A07            rtsd    #1Ch, r6-r10
