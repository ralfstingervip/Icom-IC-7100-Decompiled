; ============================================================================
; Function: sub_FFF05884
; Address:  0xFFF05884 - 0xFFF0589B (size=23 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF0589B (sub_FFF0589B) [Code_Near_Jump]
;   <- 0xFFF078F0 (sub_FFF07847) [Code_Near_Call]
;   <- 0xFFF07A73 (sub_FFF07938) [Code_Near_Call]
;   <- 0xFFF07BE4 (sub_FFF07B3A) [Code_Near_Call]
;   <- 0xFFF07D1D (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07D9A (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07E81 (sub_FFF07E0E) [Code_Near_Call]
;   <- 0xFFF0801F (sub_FFF0801F) [Code_Near_Call]
;   <- 0xFFF08128 (sub_FFF080D7) [Code_Near_Call]
;   <- 0xFFF0A590 (sub_FFF0A529) [Code_Near_Call]
;   <- 0xFFF0A5C9 (sub_FFF0A5A9) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF058BA (sub_FFF058BA) [Code_Near_Call]
; ============================================================================

sub_FFF05884:
  ; XREF IN: 0xFFF0589B(Code_Near_Jump), 0xFFF078F0(Code_Near_Call), 0xFFF07A73(Code_Near_Call), 0xFFF07BE4(Code_Near_Call), 0xFFF07D1D(Code_Near_Call), 0xFFF07D9A(Code_Near_Call), 0xFFF07E81(Code_Near_Call), 0xFFF0801F(Code_Near_Call), ... (+3)
  FFF05884  FB4284020000      mov.l   #byte_284, r4  ; XREF OUT: 0x00000284:byte_284
  FFF0588A  5845              movu.b  [r4], r5
  FFF0588C  6601              mov.l   #0, r1
  FFF0588E  6105              cmp     #0, r5
  FFF05890  12                beq.s   loc_FFF0589A  ; XREF OUT: 0xFFF0589A:loc_FFF0589A
  FFF05891  6602              mov.l   #0, r2
  FFF05893  6611              mov.l   #1, r1
  FFF05895  392500            bsr.w   sub_FFF058BA  ; XREF OUT: 0xFFF058BA:sub_FFF058BA
  FFF05898  6611              mov.l   #1, r1
loc_FFF0589A:
  ; XREF IN: 0xFFF05890(Code_Near_Jump)
  FFF0589A  02                rts
