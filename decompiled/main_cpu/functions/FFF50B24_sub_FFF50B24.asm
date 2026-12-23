; ============================================================================
; Function: sub_FFF50B24
; Address:  0xFFF50B24 - 0xFFF50B97 (size=115 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF513B0 (sub_FFF5137C) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Jump]
; ============================================================================

sub_FFF50B24:
  ; XREF IN: 0xFFF513B0(Code_Near_Call)
  FFF50B24  FBF2618D0000      mov.l   #byte_8D61, r15  ; XREF OUT: 0x00008D61:byte_8D61
  FFF50B2A  58F4              movu.b  [r15], r4
  FFF50B2C  5815              movu.b  [r1], r5
  FFF50B2E  75545E            cmp     #5Eh, r4 ; '^'
  FFF50B31  213C              bne.b   loc_FFF50B6D  ; XREF OUT: 0xFFF50B6D:loc_FFF50B6D
  FFF50B33  6135              cmp     #3, r5
  FFF50B35  2026              beq.b   loc_FFF50B5B  ; XREF OUT: 0xFFF50B5B:loc_FFF50B5B
  FFF50B37  6125              cmp     #2, r5
  FFF50B39  2116              bne.b   loc_FFF50B4F  ; XREF OUT: 0xFFF50B4F:loc_FFF50B4F
  FFF50B3B  FB22C40C0000      mov.l   #byte_CC4, r2  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF50B41  B8A5              movu.w  4[r2], r5
  FFF50B43  06C92501          add     2[r2].uw, r5
  FFF50B47  5F53              movu.w  r5, r3
  FFF50B49  06C51301          cmp     2[r1].uw, r3
  FFF50B4D  200E              beq.b   loc_FFF50B5B  ; XREF OUT: 0xFFF50B5B:loc_FFF50B5B
loc_FFF50B4F:
  ; XREF IN: 0xFFF50B39(Code_Near_Jump)
  FFF50B4F  6612              mov.l   #1, r2
  FFF50B51  6621              mov.l   #2, r1
  FFF50B53  6603              mov.l   #0, r3
  FFF50B55  055904FC          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF50B59  2E32              bra.b   loc_FFF50B8B  ; XREF OUT: 0xFFF50B8B:loc_FFF50B8B
loc_FFF50B5B:
  ; XREF IN: 0xFFF50B35(Code_Near_Jump), 0xFFF50B4D(Code_Near_Jump)
  FFF50B5B  6604              mov.l   #0, r4
  FFF50B5D  FB22A50AF5FF      mov.l   #sub_FFF50AA5, r2  ; XREF OUT: 0xFFF50AA5:sub_FFF50AA5
  FFF50B63  66A1              mov.l   #0Ah, r1
  FFF50B65  EF43              mov.l   r4, r3
  FFF50B67  050604FC          bsr.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
  FFF50B6B  2E26              bra.b   loc_FFF50B91  ; XREF OUT: 0xFFF50B91:loc_FFF50B91
loc_FFF50B6D:
  ; XREF IN: 0xFFF50B31(Code_Near_Jump)
  FFF50B6D  6135              cmp     #3, r5
  FFF50B6F  201F              beq.b   loc_FFF50B8E  ; XREF OUT: 0xFFF50B8E:loc_FFF50B8E
  FFF50B71  6125              cmp     #2, r5
  FFF50B73  2115              bne.b   loc_FFF50B88  ; XREF OUT: 0xFFF50B88:loc_FFF50B88
  FFF50B75  FB22C40C0000      mov.l   #byte_CC4, r2  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF50B7B  B8A5              movu.w  4[r2], r5
  FFF50B7D  06C92501          add     2[r2].uw, r5
  FFF50B81  5F55              movu.w  r5, r5
  FFF50B83  06C51501          cmp     2[r1].uw, r5
  FFF50B87  17                beq.s   loc_FFF50B8E  ; XREF OUT: 0xFFF50B8E:loc_FFF50B8E
loc_FFF50B88:
  ; XREF IN: 0xFFF50B73(Code_Near_Jump)
  FFF50B88  F8F402            mov.b   #2, [r15]
loc_FFF50B8B:
  ; XREF IN: 0xFFF50B59(Code_Near_Jump)
  FFF50B8B  6621              mov.l   #2, r1
  FFF50B8D  0E                bra.s   loc_FFF50B93  ; XREF OUT: 0xFFF50B93:loc_FFF50B93
loc_FFF50B8E:
  ; XREF IN: 0xFFF50B6F(Code_Near_Jump), 0xFFF50B87(Code_Near_Jump)
  FFF50B8E  F8F40A            mov.b   #0Ah, [r15]
loc_FFF50B91:
  ; XREF IN: 0xFFF50B6B(Code_Near_Jump)
  FFF50B91  6611              mov.l   #1, r1
loc_FFF50B93:
  ; XREF IN: 0xFFF50B8D(Code_Near_Jump)
  FFF50B93  043D50FB          bra.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
