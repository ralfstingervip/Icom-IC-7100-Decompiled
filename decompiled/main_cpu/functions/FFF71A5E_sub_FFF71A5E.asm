; ============================================================================
; Function: sub_FFF71A5E
; Address:  0xFFF71A5E - 0xFFF71A8D (size=47 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF79C4C (sub_FFF79C3D) [Code_Near_Call]
;   <- 0xFFF79CF5 (sub_FFF79CED) [Code_Near_Call]
;   <- 0xFFF79DBB (sub_FFF79DAF) [Code_Near_Call]
;   <- 0xFFF79DF6 (sub_FFF79DEA) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF703DB (sub_FFF703DB) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF71A5E:
  ; XREF IN: 0xFFF79C4C(Code_Near_Call), 0xFFF79CF5(Code_Near_Call), 0xFFF79DBB(Code_Near_Call), 0xFFF79DF6(Code_Near_Call)
  FFF71A5E  7EA6              push.l  r6
  FFF71A60  5B11              movu.b  r1, r1
  FFF71A62  FB328ED3F9FF      mov.l   #unk_FFF9D38E, r3  ; XREF OUT: 0xFFF9D38E:unk_FFF9D38E
  FFF71A68  EF26              mov.l   r2, r6
  FFF71A6A  4431              cmp     [r3], r1
  FFF71A6C  2811              bge.b   loc_FFF71A7D  ; XREF OUT: 0xFFF71A7D:loc_FFF71A7D
  FFF71A6E  6106              cmp     #0, r6
  FFF71A70  200D              beq.b   loc_FFF71A7D  ; XREF OUT: 0xFFF71A7D:loc_FFF71A7D
  FFF71A72  0569E9FF          bsr.a   sub_FFF703DB  ; XREF OUT: 0xFFF703DB:sub_FFF703DB
  FFF71A76  C361              mov.b   r1, [r6]
  FFF71A78  6601              mov.l   #0, r1
  FFF71A7A  3F6601            rtsd    #4, r6-r6
loc_FFF71A7D:
  ; XREF IN: 0xFFF71A6C(Code_Near_Jump), 0xFFF71A70(Code_Near_Jump)
  FFF71A7D  FB12003422C0      mov.l   #-3FDDCC00h, r1
  FFF71A83  05C2E7FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF71A87  FB16FF            mov.l   #-1, r1
  FFF71A8A  3F6601            rtsd    #4, r6-r6
