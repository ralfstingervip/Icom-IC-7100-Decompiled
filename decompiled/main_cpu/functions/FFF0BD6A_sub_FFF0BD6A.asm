; ============================================================================
; Function: sub_FFF0BD6A
; Address:  0xFFF0BD6A - 0xFFF0BDAD (size=67 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0BB55 (sub_FFF0BA9F) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF36DF5 (sub_FFF36DF5) [Code_Near_Call]
;   -> 0xFFF36D10 (sub_FFF36D10) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF0BDFB (sub_FFF0BDFB) [Code_Near_Call]
;   -> 0xFFF0BA65 (sub_FFF0BA65) [Code_Near_Call]
;   -> 0xFFF0BE0D (sub_FFF0BE0D) [Code_Near_Call]
;   -> 0xFFF24386 (sub_FFF24386) [Code_Near_Call]
; ============================================================================

sub_FFF0BD6A:
  ; XREF IN: 0xFFF0BB55(Code_Near_Call)
  FFF0BD6A  6E67              pushm   r6-r7
  FFF0BD6C  5B16              movu.b  r1, r6
  FFF0BD6E  EF27              mov.l   r2, r7
  FFF0BD70  0585B002          bsr.a   sub_FFF36DF5  ; XREF OUT: 0xFFF36DF5:sub_FFF36DF5
  FFF0BD74  6101              cmp     #0, r1
  FFF0BD76  200E              beq.b   loc_FFF0BD84  ; XREF OUT: 0xFFF0BD84:loc_FFF0BD84
  FFF0BD78  0598AF02          bsr.a   sub_FFF36D10  ; XREF OUT: 0xFFF36D10:sub_FFF36D10
  FFF0BD7C  05B82B03          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF0BD80  05922C03          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
loc_FFF0BD84:
  ; XREF IN: 0xFFF0BD76(Code_Near_Jump)
  FFF0BD84  FB52ECD4F7FF      mov.l   #unk_FFF7D4EC, r5  ; XREF OUT: 0xFFF7D4EC:unk_FFF7D4EC
  FFF0BD8A  FDC464            shll    #4, r6, r4
  FFF0BD8D  4B45              add     r4, r5
  FFF0BD8F  EC54              mov.l   [r5], r4
  FFF0BD91  7F14              jsr     r4
  FFF0BD93  6101              cmp     #0, r1
  FFF0BD95  17                beq.s   loc_FFF0BD9C  ; XREF OUT: 0xFFF0BD9C:loc_FFF0BD9C
  FFF0BD96  396500            bsr.w   sub_FFF0BDFB  ; XREF OUT: 0xFFF0BDFB:sub_FFF0BDFB
  FFF0BD99  3F6702            rtsd    #8, r6-r7
loc_FFF0BD9C:
  ; XREF IN: 0xFFF0BD95(Code_Near_Jump)
  FFF0BD9C  EF61              mov.l   r6, r1
  FFF0BD9E  5B72              movu.b  r7, r2
  FFF0BDA0  39C5FC            bsr.w   sub_FFF0BA65  ; XREF OUT: 0xFFF0BA65:sub_FFF0BA65
  FFF0BDA3  396A00            bsr.w   sub_FFF0BE0D  ; XREF OUT: 0xFFF0BE0D:sub_FFF0BE0D
  FFF0BDA6  05E08501          bsr.a   sub_FFF24386  ; XREF OUT: 0xFFF24386:sub_FFF24386
  FFF0BDAA  3F6702            rtsd    #8, r6-r7
