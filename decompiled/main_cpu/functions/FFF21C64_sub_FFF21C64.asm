; ============================================================================
; Function: sub_FFF21C64
; Address:  0xFFF21C64 - 0xFFF21D2D (size=201 bytes, chunks=1)
; Callees (8):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
;   -> 0xFFF3F4D5 (sub_FFF3F4D5) [Code_Near_Call]
;   -> 0xFFF1AD69 (sub_FFF1AD69) [Code_Near_Call]
;   -> 0xFFF2AD40 (sub_FFF2AD40) [Code_Near_Call]
;   -> 0xFFF2AD77 (sub_FFF2AD77) [Code_Near_Call]
;   -> 0xFFF2ACDD (sub_FFF2ACDD) [Code_Near_Call]
; ============================================================================

sub_FFF21C64:
  ; XREF IN: 0xFFF7F314(Data_Offset)
  FFF21C64  6611              mov.l   #1, r1
  FFF21C66  0B                bra.s   loc_FFF21C69  ; XREF OUT: 0xFFF21C69:loc_FFF21C69
loc_FFF21C67:
  ; XREF IN: 0xFFF7F31C(Data_Offset)
  FFF21C67  6601              mov.l   #0, r1
loc_FFF21C69:
  ; XREF IN: 0xFFF21C66(Code_Near_Jump)
  FFF21C69  7EA6              push.l  r6
  FFF21C6B  5B16              movu.b  r1, r6
  FFF21C6D  05C7CC01          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF21C71  05A1CD01          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF21C75  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF21C7B  F5464A            btst    #6, 4Ah[r4].b
  FFF21C7E  1E                bne.s   loc_FFF21C84  ; XREF OUT: 0xFFF21C84:loc_FFF21C84
  FFF21C7F  F5474A            btst    #7, 4Ah[r4].b
  FFF21C82  201B              beq.b   loc_FFF21C9D  ; XREF OUT: 0xFFF21C9D:loc_FFF21C9D
loc_FFF21C84:
  ; XREF IN: 0xFFF21C7E(Code_Near_Jump)
  FFF21C84  FB32C1D50000      mov.l   #byte_D5C1, r3  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF21C8A  B135              movu.b  4[r3], r5
  FFF21C8C  64F5              and     #0Fh, r5
  FFF21C8E  6185              cmp     #8, r5
  FFF21C90  210D              bne.b   loc_FFF21C9D  ; XREF OUT: 0xFFF21C9D:loc_FFF21C9D
  FFF21C92  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF21C98  F457              btst    #7, [r5].b
  FFF21C9A  3B8E00            bne.w   loc_FFF21D28  ; XREF OUT: 0xFFF21D28:loc_FFF21D28
loc_FFF21C9D:
  ; XREF IN: 0xFFF21C82(Code_Near_Jump), 0xFFF21C90(Code_Near_Jump)
  FFF21C9D  052B5101          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF21CA1  6101              cmp     #0, r1
  FFF21CA3  3B8500            bne.w   loc_FFF21D28  ; XREF OUT: 0xFFF21D28:loc_FFF21D28
  FFF21CA6  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF21CAC  F5474A            btst    #7, 4Ah[r4].b
  FFF21CAF  2066              beq.b   loc_FFF21D15  ; XREF OUT: 0xFFF21D15:loc_FFF21D15
  FFF21CB1  FB5224BB0000      mov.l   #byte_BB24, r5  ; XREF OUT: 0x0000BB24:byte_BB24
  FFF21CB7  EC51              mov.l   [r5], r1
  FFF21CB9  051CD801          bsr.a   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF21CBD  6111              cmp     #1, r1
  FFF21CBF  17                beq.s   loc_FFF21CC6  ; XREF OUT: 0xFFF21CC6:loc_FFF21CC6
  FFF21CC0  6121              cmp     #2, r1
  FFF21CC2  2027              beq.b   loc_FFF21CE9  ; XREF OUT: 0xFFF21CE9:loc_FFF21CE9
  FFF21CC4  2E64              bra.b   loc_FFF21D28  ; XREF OUT: 0xFFF21D28:loc_FFF21D28
loc_FFF21CC6:
  ; XREF IN: 0xFFF21CBF(Code_Near_Jump)
  FFF21CC6  FBF221BB0000      mov.l   #byte_BB21, r15  ; XREF OUT: 0x0000BB21:byte_BB21
  FFF21CCC  58F1              movu.b  [r15], r1
  FFF21CCE  EF64              mov.l   r6, r4
  FFF21CD0  6613              mov.l   #1, r3
  FFF21CD2  6602              mov.l   #0, r2
  FFF21CD4  059590FF          bsr.a   sub_FFF1AD69  ; XREF OUT: 0xFFF1AD69:sub_FFF1AD69
  FFF21CD8  FBF221BB0000      mov.l   #byte_BB21, r15  ; XREF OUT: 0x0000BB21:byte_BB21
  FFF21CDE  44F1              cmp     [r15], r1
  FFF21CE0  2048              beq.b   loc_FFF21D28  ; XREF OUT: 0xFFF21D28:loc_FFF21D28
  FFF21CE2  C3F1              mov.b   r1, [r15]
  FFF21CE4  71116A            add     #6Ah, r1, r1 ; 'j'
  FFF21CE7  2E26              bra.b   loc_FFF21D0D  ; XREF OUT: 0xFFF21D0D:loc_FFF21D0D
loc_FFF21CE9:
  ; XREF IN: 0xFFF21CC2(Code_Near_Jump)
  FFF21CE9  FBF221BB0000      mov.l   #byte_BB21, r15  ; XREF OUT: 0x0000BB21:byte_BB21
  FFF21CEF  59F101            movu.b  1[r15], r1
  FFF21CF2  EF64              mov.l   r6, r4
  FFF21CF4  6613              mov.l   #1, r3
  FFF21CF6  6602              mov.l   #0, r2
  FFF21CF8  057190FF          bsr.a   sub_FFF1AD69  ; XREF OUT: 0xFFF1AD69:sub_FFF1AD69
  FFF21CFC  FBF221BB0000      mov.l   #byte_BB21, r15  ; XREF OUT: 0x0000BB21:byte_BB21
  FFF21D02  45F101            cmp     1[r15], r1
  FFF21D05  2023              beq.b   loc_FFF21D28  ; XREF OUT: 0xFFF21D28:loc_FFF21D28
  FFF21D07  C7F101            mov.b   r1, 1[r15]
  FFF21D0A  71116C            add     #6Ch, r1, r1 ; 'l'
loc_FFF21D0D:
  ; XREF IN: 0xFFF21CE7(Code_Near_Jump)
  FFF21D0D  5B11              movu.b  r1, r1
  FFF21D0F  05319000          bsr.a   sub_FFF2AD40  ; XREF OUT: 0xFFF2AD40:sub_FFF2AD40
  FFF21D13  2E15              bra.b   loc_FFF21D28  ; XREF OUT: 0xFFF21D28:loc_FFF21D28
loc_FFF21D15:
  ; XREF IN: 0xFFF21CAF(Code_Near_Jump)
  FFF21D15  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF21D1B  59514B            movu.b  4Bh[r5], r1
  FFF21D1E  EF62              mov.l   r6, r2
  FFF21D20  05579000          bsr.a   sub_FFF2AD77  ; XREF OUT: 0xFFF2AD77:sub_FFF2AD77
  FFF21D24  05B98F00          bsr.a   sub_FFF2ACDD  ; XREF OUT: 0xFFF2ACDD:sub_FFF2ACDD
loc_FFF21D28:
  ; XREF IN: 0xFFF21C9A(Code_Near_Jump), 0xFFF21CA3(Code_Near_Jump), 0xFFF21CC4(Code_Near_Jump), 0xFFF21CE0(Code_Near_Jump), 0xFFF21D05(Code_Near_Jump), 0xFFF21D13(Code_Near_Jump)
  FFF21D28  6601              mov.l   #0, r1
  FFF21D2A  3F6601            rtsd    #4, r6-r6
