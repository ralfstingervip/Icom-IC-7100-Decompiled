; ============================================================================
; Function: sub_FFF5CF0D
; Address:  0xFFF5CF0D - 0xFFF5CF5E (size=81 bytes, chunks=1)
; Callers (21):
;   <- 0xFFF5D261 (sub_FFF5D22B) [Code_Near_Call]
;   <- 0xFFF5D271 (sub_FFF5D22B) [Code_Near_Call]
;   <- 0xFFF5D340 (sub_FFF5D22B) [Code_Near_Call]
;   <- 0xFFF5D3DB (sub_FFF5D22B) [Code_Near_Call]
;   <- 0xFFF5D4B1 (sub_FFF5D47F) [Code_Near_Call]
;   <- 0xFFF5D530 (sub_FFF5D47F) [Code_Near_Call]
;   <- 0xFFF5D58A (sub_FFF5D47F) [Code_Near_Call]
;   <- 0xFFF5D6B3 (sub_FFF5D642) [Code_Near_Call]
;   <- 0xFFF5D6DA (sub_FFF5D642) [Code_Near_Call]
;   <- 0xFFF5D71F (sub_FFF5D642) [Code_Near_Call]
;   <- 0xFFF5D72A (sub_FFF5D642) [Code_Near_Call]
;   <- 0xFFF5D7B3 (sub_FFF5D742) [Code_Near_Call]
;   <- 0xFFF5D7D6 (sub_FFF5D742) [Code_Near_Call]
;   <- 0xFFF5D818 (sub_FFF5D742) [Code_Near_Call]
;   <- 0xFFF5D82D (sub_FFF5D742) [Code_Near_Call]
;   <- 0xFFF5D951 (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF5D985 (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF5E7FC (sub_FFF5E7DB) [Code_Near_Call]
;   <- 0xFFF5E81C (sub_FFF5E7DB) [Code_Near_Call]
;   <- 0xFFF5F44D (sub_FFF5F3E3) [Code_Near_Call]
;   <- 0xFFF5F47A (sub_FFF5F3E3) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
;   -> 0xFFF5FAC8 (sub_FFF5FAC8) [Code_Near_Call]
; ============================================================================

sub_FFF5CF0D:
  ; XREF IN: 0xFFF5D261(Code_Near_Call), 0xFFF5D271(Code_Near_Call), 0xFFF5D340(Code_Near_Call), 0xFFF5D3DB(Code_Near_Call), 0xFFF5D4B1(Code_Near_Call), 0xFFF5D530(Code_Near_Call), 0xFFF5D58A(Code_Near_Call), 0xFFF5D6B3(Code_Near_Call), ... (+13)
  FFF5CF0D  6E67              pushm   r6-r7
  FFF5CF0F  EF17              mov.l   r1, r7
  FFF5CF11  05E68DFD          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF5CF15  FB3206160100      mov.l   #byte_11606, r3  ; XREF OUT: 0x00011606:byte_11606
  FFF5CF1B  5835              movu.b  [r3], r5
  FFF5CF1D  FB4207160100      mov.l   #byte_11607, r4  ; XREF OUT: 0x00011607:byte_11607
  FFF5CF23  6215              add     #1, r5
  FFF5CF25  C335              mov.b   r5, [r3]
  FFF5CF27  F84401            mov.b   #1, [r4]
  FFF5CF2A  05EA8DFD          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF5CF2E  6107              cmp     #0, r7
  FFF5CF30  2A06              bgt.b   loc_FFF5CF36  ; XREF OUT: 0xFFF5CF36:loc_FFF5CF36
  FFF5CF32  6626              mov.l   #2, r6
  FFF5CF34  2E11              bra.b   loc_FFF5CF45  ; XREF OUT: 0xFFF5CF45:loc_FFF5CF45
loc_FFF5CF36:
  ; XREF IN: 0xFFF5CF30(Code_Near_Jump), 0xFFF5CF43(Code_Near_Jump)
  FFF5CF36  6612              mov.l   #1, r2
  FFF5CF38  EF71              mov.l   r7, r1
  FFF5CF3A  398E2B            bsr.w   sub_FFF5FAC8  ; XREF OUT: 0xFFF5FAC8:sub_FFF5FAC8
  FFF5CF3D  711600            add     #0, r1, r6
  FFF5CF40  15                beq.s   loc_FFF5CF45  ; XREF OUT: 0xFFF5CF45:loc_FFF5CF45
  FFF5CF41  6106              cmp     #0, r6
  FFF5CF43  28F3              bge.b   loc_FFF5CF36  ; XREF OUT: 0xFFF5CF36:loc_FFF5CF36
loc_FFF5CF45:
  ; XREF IN: 0xFFF5CF34(Code_Near_Jump), 0xFFF5CF40(Code_Near_Jump)
  FFF5CF45  05B28DFD          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF5CF49  FB3206160100      mov.l   #byte_11606, r3  ; XREF OUT: 0x00011606:byte_11606
  FFF5CF4F  5835              movu.b  [r3], r5
  FFF5CF51  6015              sub     #1, r5
  FFF5CF53  C335              mov.b   r5, [r3]
  FFF5CF55  05BF8DFD          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF5CF59  EF61              mov.l   r6, r1
  FFF5CF5B  3F6702            rtsd    #8, r6-r7
