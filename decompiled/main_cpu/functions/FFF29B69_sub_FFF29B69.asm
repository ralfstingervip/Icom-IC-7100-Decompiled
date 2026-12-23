; ============================================================================
; Function: sub_FFF29B69
; Address:  0xFFF29B69 - 0xFFF29B8A (size=33 bytes, chunks=1)
; Callers (15):
;   <- 0xFFF0D07E (sub_FFF0D035) [Code_Near_Call]
;   <- 0xFFF0D8EB (sub_FFF0D8E7) [Code_Near_Call]
;   <- 0xFFF2997E (sub_FFF2997A) [Code_Near_Call]
;   <- 0xFFF299F5 (sub_FFF299ED) [Code_Near_Call]
;   <- 0xFFF29A93 (sub_FFF29A8D) [Code_Near_Call]
;   <- 0xFFF29B28 (sub_FFF29B28) [Code_Near_Call]
;   <- 0xFFF29B54 (sub_FFF29B50) [Code_Near_Call]
;   <- 0xFFF29B8A (sub_FFF29B8A) [Code_Near_Call]
;   <- 0xFFF29B93 (sub_FFF29B93) [Code_Near_Call]
;   <- 0xFFF29BB0 (sub_FFF29BAE) [Code_Near_Call]
;   <- 0xFFF29BF3 (sub_FFF29BF3) [Code_Near_Call]
;   <- 0xFFF29C07 (sub_FFF29C03) [Code_Near_Call]
;   <- 0xFFF29C26 (sub_FFF29C1E) [Code_Near_Call]
;   <- 0xFFF2B3DB (sub_FFF2B301) [Code_Near_Call]
;   <- 0xFFF2B3EF (sub_FFF2B301) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9C0C8: '\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t'
; ============================================================================

sub_FFF29B69:
  ; XREF IN: 0xFFF0D07E(Code_Near_Call), 0xFFF0D8EB(Code_Near_Call), 0xFFF2997E(Code_Near_Call), 0xFFF299F5(Code_Near_Call), 0xFFF29A93(Code_Near_Call), 0xFFF29B28(Code_Near_Call), 0xFFF29B54(Code_Near_Call), 0xFFF29B8A(Code_Near_Call), ... (+7)
  FFF29B69  FB521AAF0000      mov.l   #byte_AF1A, r5  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF29B6F  5854              movu.b  [r5], r4
  FFF29B71  F456              btst    #6, [r5].b
  FFF29B73  FCDB32            scgeu.l r3
  FFF29B76  6DA4              shll    #1Ah, r4
  FFF29B78  6C43              shll    #4, r3
  FFF29B7A  69C4              shlr    #1Ch, r4
  FFF29B7C  4B43              add     r4, r3
  FFF29B7E  FB22C8C0F9FF      mov.l   #asc_FFF9C0C8, r2; "\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t"  ; XREF OUT: 0xFFF9C0C8:asc_FFF9C0C8
  FFF29B84  5B33              movu.b  r3, r3
  FFF29B86  FEC321            movu.b  [r3, r2], r1
  FFF29B89  02                rts
