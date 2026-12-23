; ============================================================================
; Function: sub_FFF0F289
; Address:  0xFFF0F289 - 0xFFF0F300 (size=119 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF0F189 (sub_FFF0F189) [Code_Near_Call]
;   -> 0xFFF1B387 (sub_FFF1B387) [Code_Near_Call]
;   -> 0xFFF0F1BF (sub_FFF0F1BF) [Code_Near_Call]
;   -> 0xFFF0EC0B (sub_FFF0EC0B) [Code_Near_Call]
;   -> 0xFFF0EC41 (sub_FFF0EC41) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF0F289:
  ; XREF IN: 0xFFF7F574(Data_Offset)
  FFF0F289  6E68              pushm   r6-r8
  FFF0F28B  FB42E08C0000      mov.l   #byte_8CE0, r4  ; XREF OUT: 0x00008CE0:byte_8CE0
  FFF0F291  B04D              movu.b  1[r4], r5
  FFF0F293  6628              mov.l   #2, r8
  FFF0F295  6105              cmp     #0, r5
  FFF0F297  200C              beq.b   loc_FFF0F2A3  ; XREF OUT: 0xFFF0F2A3:loc_FFF0F2A3
  FFF0F299  FB52E08C0000      mov.l   #byte_8CE0, r5  ; XREF OUT: 0x00008CE0:byte_8CE0
  FFF0F29F  F056              bset    #6, [r5].b
  FFF0F2A1  2E5A              bra.b   loc_FFF0F2FB  ; XREF OUT: 0xFFF0F2FB:loc_FFF0F2FB
loc_FFF0F2A3:
  ; XREF IN: 0xFFF0F297(Code_Near_Jump)
  FFF0F2A3  39E6FE            bsr.w   sub_FFF0F189  ; XREF OUT: 0xFFF0F189:sub_FFF0F189
  FFF0F2A6  6101              cmp     #0, r1
  FFF0F2A8  2053              beq.b   loc_FFF0F2FB  ; XREF OUT: 0xFFF0F2FB:loc_FFF0F2FB
  FFF0F2AA  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF0F2B0  5855              movu.b  [r5], r5
  FFF0F2B2  FB128ED10000      mov.l   #byte_D18E, r1  ; XREF OUT: 0x0000D18E:byte_D18E
  FFF0F2B8  EF57              mov.l   r5, r7
  FFF0F2BA  751546            mul     #46h, r5 ; 'F'
  FFF0F2BD  4B51              add     r5, r1
  FFF0F2BF  6603              mov.l   #0, r3
  FFF0F2C1  754246            mov.l   #46h, r2 ; 'F'
  FFF0F2C4  05C3C000          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF0F2C8  711600            add     #0, r1, r6
  FFF0F2CB  2030              beq.b   loc_FFF0F2FB  ; XREF OUT: 0xFFF0F2FB:loc_FFF0F2FB
  FFF0F2CD  39F2FE            bsr.w   sub_FFF0F1BF  ; XREF OUT: 0xFFF0F1BF:sub_FFF0F1BF
  FFF0F2D0  6101              cmp     #0, r1
  FFF0F2D2  2019              beq.b   loc_FFF0F2EB  ; XREF OUT: 0xFFF0F2EB:loc_FFF0F2EB
  FFF0F2D4  EF75              mov.l   r7, r5
  FFF0F2D6  751546            mul     #46h, r5 ; 'F'
  FFF0F2D9  FB128ED10000      mov.l   #byte_D18E, r1  ; XREF OUT: 0x0000D18E:byte_D18E
  FFF0F2DF  4B51              add     r5, r1
  FFF0F2E1  EF62              mov.l   r6, r2
  FFF0F2E3  3928F9            bsr.w   sub_FFF0EC0B  ; XREF OUT: 0xFFF0EC0B:sub_FFF0EC0B
  FFF0F2E6  395BF9            bsr.w   sub_FFF0EC41  ; XREF OUT: 0xFFF0EC41:sub_FFF0EC41
  FFF0F2E9  6618              mov.l   #1, r8
loc_FFF0F2EB:
  ; XREF IN: 0xFFF0F2D2(Code_Near_Jump)
  FFF0F2EB  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0F2F1  B94D              movu.w  0Ah[r4], r5
  FFF0F2F3  755514            cmp     #14h, r5
  FFF0F2F6  1D                bne.s   loc_FFF0F2FB  ; XREF OUT: 0xFFF0F2FB:loc_FFF0F2FB
  FFF0F2F7  0578CC02          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF0F2FB:
  ; XREF IN: 0xFFF0F2A1(Code_Near_Jump), 0xFFF0F2A8(Code_Near_Jump), 0xFFF0F2CB(Code_Near_Jump), 0xFFF0F2F6(Code_Near_Jump)
  FFF0F2FB  EF81              mov.l   r8, r1
  FFF0F2FD  3F6803            rtsd    #0Ch, r6-r8
