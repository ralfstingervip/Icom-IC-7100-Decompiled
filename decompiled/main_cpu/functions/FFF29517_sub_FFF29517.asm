; ============================================================================
; Function: sub_FFF29517
; Address:  0xFFF29517 - 0xFFF29536 (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF292BF (sub_FFF2927C) [Code_Near_Call]
; ============================================================================

sub_FFF29517:
  ; XREF IN: 0xFFF292BF(Code_Near_Call)
  FFF29517  FB521AAF0000      mov.l   #byte_AF1A, r5  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF2951D  F55002            btst    #0, 2[r5].b
  FFF29520  2015              beq.b   loc_FFF29535  ; XREF OUT: 0xFFF29535:loc_FFF29535
  FFF29522  F55703            btst    #7, 3[r5].b
  FFF29525  2010              beq.b   loc_FFF29535  ; XREF OUT: 0xFFF29535:loc_FFF29535
  FFF29527  FB42C6C20000      mov.l   #byte_C2C6, r4  ; XREF OUT: 0x0000C2C6:byte_C2C6
  FFF2952D  5845              movu.b  [r4], r5
  FFF2952F  6115              cmp     #1, r5
  FFF29531  1C                bne.s   loc_FFF29535  ; XREF OUT: 0xFFF29535:loc_FFF29535
  FFF29532  F84402            mov.b   #2, [r4]
loc_FFF29535:
  ; XREF IN: 0xFFF29520(Code_Near_Jump), 0xFFF29525(Code_Near_Jump), 0xFFF29531(Code_Near_Jump)
  FFF29535  02                rts
