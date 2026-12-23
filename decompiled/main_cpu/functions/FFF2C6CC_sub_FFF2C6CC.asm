; ============================================================================
; Function: sub_FFF2C6CC
; Address:  0xFFF2C6CC - 0xFFF2C6FD (size=49 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF29536 (sub_FFF29536) [Code_Near_Call]
;   -> 0xFFF3CA7C (sub_FFF3CA7C) [Code_Near_Call]
;   -> 0xFFF2B87B (sub_FFF2B87B) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
; ============================================================================

sub_FFF2C6CC:
  ; XREF IN: 0xFFF2C6FF(Data_Offset)
  FFF2C6CC  7EA6              push.l  r6
  FFF2C6CE  EF16              mov.l   r1, r6
  FFF2C6D0  6601              mov.l   #0, r1
  FFF2C6D2  0564CEFF          bsr.a   sub_FFF29536  ; XREF OUT: 0xFFF29536:sub_FFF29536
  FFF2C6D6  05A60301          bsr.a   sub_FFF3CA7C  ; XREF OUT: 0xFFF3CA7C:sub_FFF3CA7C
  FFF2C6DA  6601              mov.l   #0, r1
  FFF2C6DC  399FF1            bsr.w   sub_FFF2B87B  ; XREF OUT: 0xFFF2B87B:sub_FFF2B87B
  FFF2C6DF  FB4228340000      mov.l   #byte_3428, r4  ; XREF OUT: 0x00003428:byte_3428
  FFF2C6E5  F84500            mov.w   #0, [r4]
  FFF2C6E8  6611              mov.l   #1, r1
  FFF2C6EA  39C3F1            bsr.w   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF2C6ED  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2C6F3  F054              bset    #4, [r5].b
  FFF2C6F5  F86403            mov.b   #3, [r6]
  FFF2C6F8  6621              mov.l   #2, r1
  FFF2C6FA  3F6601            rtsd    #4, r6-r6
