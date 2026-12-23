; ============================================================================
; Function: sub_FFF35BB5
; Address:  0xFFF35BB5 - 0xFFF35C5F (size=170 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF223BF (sub_FFF2237E) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF35C5F (sub_FFF35C5F) [Code_Near_Call]
;   -> 0xFFF35C7F (sub_FFF35C7F) [Code_Near_Call]
;   -> 0xFFF35C98 (sub_FFF35C98) [Code_Near_Call]
; ============================================================================

sub_FFF35BB5:
  ; XREF IN: 0xFFF223BF(Code_Near_Call)
  FFF35BB5  6E6B              pushm   r6-r11
  FFF35BB7  FB9214BC0000      mov.l   #byte_BC14, r9  ; XREF OUT: 0x0000BC14:byte_BC14
  FFF35BBD  589A              movu.b  [r9], r10
  FFF35BBF  599701            movu.b  1[r9], r7
  FFF35BC2  599802            movu.b  2[r9], r8
  FFF35BC5  5B1B              movu.b  r1, r11
loc_FFF35BC7:
  ; XREF IN: 0xFFF35C4B(Code_Near_Jump)
  FFF35BC7  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF35BCD  F457              btst    #7, [r5].b
  FFF35BCF  FCDB52            scgeu.l r5
  FFF35BD2  6108              cmp     #0, r8
  FFF35BD4  2133              bne.b   loc_FFF35C07  ; XREF OUT: 0xFFF35C07:loc_FFF35C07
  FFF35BD6  EF71              mov.l   r7, r1
  FFF35BD8  610B              cmp     #0, r11
  FFF35BDA  2112              bne.b   loc_FFF35BEC  ; XREF OUT: 0xFFF35BEC:loc_FFF35BEC
  FFF35BDC  6017              sub     #1, r7
  FFF35BDE  5B77              movu.b  r7, r7
  FFF35BE0  6117              cmp     #1, r7
  FFF35BE2  280A              bge.b   loc_FFF35BEC  ; XREF OUT: 0xFFF35BEC:loc_FFF35BEC
  FFF35BE4  FB22C8B10000      mov.l   #byte_B1C8, r2  ; XREF OUT: 0x0000B1C8:byte_B1C8
  FFF35BEA  5827              movu.b  [r2], r7
loc_FFF35BEC:
  ; XREF IN: 0xFFF35BDA(Code_Near_Jump), 0xFFF35BE2(Code_Near_Jump)
  FFF35BEC  6105              cmp     #0, r5
  FFF35BEE  1A                bne.s   loc_FFF35BF8  ; XREF OUT: 0xFFF35BF8:loc_FFF35BF8
  FFF35BEF  5B11              movu.b  r1, r1
  FFF35BF1  396E00            bsr.w   sub_FFF35C5F  ; XREF OUT: 0xFFF35C5F:sub_FFF35C5F
  FFF35BF4  6101              cmp     #0, r1
  FFF35BF6  211D              bne.b   loc_FFF35C13  ; XREF OUT: 0xFFF35C13:loc_FFF35C13
loc_FFF35BF8:
  ; XREF IN: 0xFFF35BEE(Code_Near_Jump)
  FFF35BF8  5BAA              movu.b  r10, r10
  FFF35BFA  47A7              cmp     r10, r7
  FFF35BFC  211E              bne.b   loc_FFF35C1A  ; XREF OUT: 0xFFF35C1A:loc_FFF35C1A
  FFF35BFE  6601              mov.l   #0, r1
  FFF35C00  397F00            bsr.w   sub_FFF35C7F  ; XREF OUT: 0xFFF35C7F:sub_FFF35C7F
  FFF35C03  6618              mov.l   #1, r8
  FFF35C05  2E4F              bra.b   loc_FFF35C54  ; XREF OUT: 0xFFF35C54:loc_FFF35C54
loc_FFF35C07:
  ; XREF IN: 0xFFF35BD4(Code_Near_Jump)
  FFF35C07  6105              cmp     #0, r5
  FFF35C09  2111              bne.b   loc_FFF35C1A  ; XREF OUT: 0xFFF35C1A:loc_FFF35C1A
  FFF35C0B  6601              mov.l   #0, r1
  FFF35C0D  395200            bsr.w   sub_FFF35C5F  ; XREF OUT: 0xFFF35C5F:sub_FFF35C5F
  FFF35C10  6101              cmp     #0, r1
  FFF35C12  10                beq.s   loc_FFF35C1A  ; XREF OUT: 0xFFF35C1A:loc_FFF35C1A
loc_FFF35C13:
  ; XREF IN: 0xFFF35BF6(Code_Near_Jump)
  FFF35C13  6601              mov.l   #0, r1
  FFF35C15  398300            bsr.w   sub_FFF35C98  ; XREF OUT: 0xFFF35C98:sub_FFF35C98
  FFF35C18  EF7A              mov.l   r7, r10
loc_FFF35C1A:
  ; XREF IN: 0xFFF35BFC(Code_Near_Jump), 0xFFF35C09(Code_Near_Jump), 0xFFF35C12(Code_Near_Jump)
  FFF35C1A  610B              cmp     #0, r11
  FFF35C1C  2012              beq.b   loc_FFF35C2E  ; XREF OUT: 0xFFF35C2E:loc_FFF35C2E
  FFF35C1E  6217              add     #1, r7
  FFF35C20  5B77              movu.b  r7, r7
  FFF35C22  FB22C8B10000      mov.l   #byte_B1C8, r2  ; XREF OUT: 0x0000B1C8:byte_B1C8
  FFF35C28  4427              cmp     [r2], r7
  FFF35C2A  2B04              ble.b   loc_FFF35C2E  ; XREF OUT: 0xFFF35C2E:loc_FFF35C2E
  FFF35C2C  6617              mov.l   #1, r7
loc_FFF35C2E:
  ; XREF IN: 0xFFF35C1C(Code_Near_Jump), 0xFFF35C2A(Code_Near_Jump)
  FFF35C2E  EF71              mov.l   r7, r1
  FFF35C30  394F00            bsr.w   sub_FFF35C7F  ; XREF OUT: 0xFFF35C7F:sub_FFF35C7F
  FFF35C33  6608              mov.l   #0, r8
  FFF35C35  459701            cmp     1[r9], r7
  FFF35C38  18                bne.s   loc_FFF35C40  ; XREF OUT: 0xFFF35C40:loc_FFF35C40
  FFF35C39  599502            movu.b  2[r9], r5
  FFF35C3C  6105              cmp     #0, r5
  FFF35C3E  2016              beq.b   loc_FFF35C54  ; XREF OUT: 0xFFF35C54:loc_FFF35C54
loc_FFF35C40:
  ; XREF IN: 0xFFF35C38(Code_Near_Jump)
  FFF35C40  6606              mov.l   #0, r6
  FFF35C42  2E0E              bra.b   loc_FFF35C50  ; XREF OUT: 0xFFF35C50:loc_FFF35C50
loc_FFF35C44:
  ; XREF IN: 0xFFF35C52(Code_Near_Jump)
  FFF35C44  EF61              mov.l   r6, r1
  FFF35C46  391900            bsr.w   sub_FFF35C5F  ; XREF OUT: 0xFFF35C5F:sub_FFF35C5F
  FFF35C49  6101              cmp     #0, r1
  FFF35C4B  3A7CFF            beq.w   loc_FFF35BC7  ; XREF OUT: 0xFFF35BC7:loc_FFF35BC7
  FFF35C4E  6216              add     #1, r6
loc_FFF35C50:
  ; XREF IN: 0xFFF35C42(Code_Near_Jump)
  FFF35C50  4776              cmp     r7, r6
  FFF35C52  29F2              blt.b   loc_FFF35C44  ; XREF OUT: 0xFFF35C44:loc_FFF35C44
loc_FFF35C54:
  ; XREF IN: 0xFFF35C05(Code_Near_Jump), 0xFFF35C3E(Code_Near_Jump)
  FFF35C54  C39A              mov.b   r10, [r9]
  FFF35C56  C79701            mov.b   r7, 1[r9]
  FFF35C59  C79802            mov.b   r8, 2[r9]
  FFF35C5C  3F6B06            rtsd    #18h, r6-r11
