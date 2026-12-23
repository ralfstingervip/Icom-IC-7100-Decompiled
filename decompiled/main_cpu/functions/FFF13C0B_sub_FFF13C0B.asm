; ============================================================================
; Function: sub_FFF13C0B
; Address:  0xFFF13C0B - 0xFFF13CC3 (size=184 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF13E50 (sub_FFF13E1D) [Code_Near_Call]
; ============================================================================

sub_FFF13C0B:
  ; XREF IN: 0xFFF13E50(Code_Near_Call)
  FFF13C0B  7EA6              push.l  r6
  FFF13C0D  6080              sub     #8, sp
  FFF13C0F  FB42F11A0100      mov.l   #byte_11AF1, r4  ; XREF OUT: 0x00011AF1:byte_11AF1
  FFF13C15  5845              movu.b  [r4], r5
  FFF13C17  6105              cmp     #0, r5
  FFF13C19  3AA700            beq.w   loc_FFF13CC0  ; XREF OUT: 0xFFF13CC0:loc_FFF13CC0
  FFF13C1C  FB4E008308        mov.l   #byte_88300, r4  ; XREF OUT: 0x00088300:byte_88300
  FFF13C21  FB2E202008        mov.l   #byte_82020, r2  ; XREF OUT: 0x00082020:byte_82020
  FFF13C26  FB3E007008        mov.l   #ICU_IR_BASE, r3  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF13C2B  714513            add     #13h, r4, r5
  FFF13C2E  FBFE022508        mov.l   #byte_82502, r15  ; XREF OUT: 0x00082502:byte_82502
  FFF13C33  F23F1E02          bclr    #7, 21Eh[r3].b
  FFF13C37  F228F703          bclr    #0, 3F7h[r2].b
  FFF13C3B  F228F603          bclr    #0, 3F6h[r2].b
  FFF13C3F  E325              mov.l   r5, [r2]
  FFF13C41  F9220166D80000    mov.l   #byte_D866, 4[r2]  ; XREF OUT: 0x0000D866:byte_D866
  FFF13C48  3E229D            mov.l   #-63h, 8[r2]
  FFF13C4B  F1F515            bset    #5, 15h[r15].b
  FFF13C4E  7541FF            mov.l   #-1, r1
  FFF13C51  C301              mov.b   r1, 8+var_8[sp]
loc_FFF13C53:
  ; XREF IN: 0xFFF13C62(Code_Near_Jump)
  FFF13C53  F54701            btst    #7, 1[r4].b
  FFF13C56  200E              beq.b   loc_FFF13C64  ; XREF OUT: 0xFFF13C64:loc_FFF13C64
  FFF13C58  5805              movu.b  8+var_8[sp], r5
  FFF13C5A  5806              movu.b  8+var_8[sp], r6
  FFF13C5C  6016              sub     #1, r6
  FFF13C5E  C306              mov.b   r6, 8+var_8[sp]
  FFF13C60  6105              cmp     #0, r5
  FFF13C62  21F1              bne.b   loc_FFF13C53  ; XREF OUT: 0xFFF13C53:loc_FFF13C53
loc_FFF13C64:
  ; XREF IN: 0xFFF13C56(Code_Near_Jump)
  FFF13C64  F14101            bset    #1, 1[r4].b
  FFF13C67  C301              mov.b   r1, 8+var_8[sp]
loc_FFF13C69:
  ; XREF IN: 0xFFF13C78(Code_Near_Jump)
  FFF13C69  F54709            btst    #7, 9[r4].b
  FFF13C6C  210E              bne.b   loc_FFF13C7A  ; XREF OUT: 0xFFF13C7A:loc_FFF13C7A
  FFF13C6E  5805              movu.b  8+var_8[sp], r5
  FFF13C70  5806              movu.b  8+var_8[sp], r6
  FFF13C72  6016              sub     #1, r6
  FFF13C74  C306              mov.b   r6, 8+var_8[sp]
  FFF13C76  6105              cmp     #0, r5
  FFF13C78  21F1              bne.b   loc_FFF13C69  ; XREF OUT: 0xFFF13C69:loc_FFF13C69
loc_FFF13C7A:
  ; XREF IN: 0xFFF13C6C(Code_Near_Jump)
  FFF13C7A  3CC2AB            mov.b   #-55h, 12h[r4]
  FFF13C7D  C301              mov.b   r1, 8+var_8[sp]
loc_FFF13C7F:
  ; XREF IN: 0xFFF13C8E(Code_Near_Jump)
  FFF13C7F  F54509            btst    #5, 9[r4].b
  FFF13C82  210E              bne.b   loc_FFF13C90  ; XREF OUT: 0xFFF13C90:loc_FFF13C90
  FFF13C84  5805              movu.b  8+var_8[sp], r5
  FFF13C86  5801              movu.b  8+var_8[sp], r1
  FFF13C88  6011              sub     #1, r1
  FFF13C8A  C301              mov.b   r1, 8+var_8[sp]
  FFF13C8C  6105              cmp     #0, r5
  FFF13C8E  21F1              bne.b   loc_FFF13C7F  ; XREF OUT: 0xFFF13C7F:loc_FFF13C7F
loc_FFF13C90:
  ; XREF IN: 0xFFF13C82(Code_Near_Jump)
  FFF13C90  C5401304          mov.b   13h[r4], 8+var_4[sp]
  FFF13C94  F138C8            bclr    #0, 0C8h[r3].b
  FFF13C97  F138F7            bclr    #0, 0F7h[r3].b
  FFF13C9A  5A358903          movu.b  389h[r3], r5
  FFF13C9E  7625F800          and     #0F8h, r5
  FFF13CA2  6535              or      #3, r5
  FFF13CA4  CB358903          mov.b   r5, 389h[r3]
  FFF13CA8  5A35F701          movu.b  1F7h[r3], r5
  FFF13CAC  7625FC00          and     #0FCh, r5
  FFF13CB0  7815              bset    #1, r5
  FFF13CB2  CB35F701          mov.b   r5, 1F7h[r3]
  FFF13CB6  F2371E02          bset    #7, 21Eh[r3].b
  FFF13CBA  F0F0              bset    #0, [r15].b
  FFF13CBC  F220F703          bset    #0, 3F7h[r2].b
loc_FFF13CC0:
  ; XREF IN: 0xFFF13C19(Code_Near_Jump)
  FFF13CC0  3F6603            rtsd    #0Ch, r6-r6
