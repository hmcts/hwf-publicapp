# Lets one submission of an application run at a time, see CHANGELOG.md.
# Scoped like every other Storage key (@session and @app_id are provided by Storage).
module SubmissionLock
  # Longer than a request to the staff app can take (60s to connect, 60s to read).
  EXPIRY = 3.minutes
  WAIT = 10.seconds

  # A second click waits for the first. Returns false, without running the
  # block, if the first is still running after the wait.
  def with_submission_lock
    return false unless acquire_submission_lock

    begin
      @metadata = nil # the request we waited for may have stored its result
      yield
      true
    ensure
      rails_store.delete(submission_lock_key)
    end
  end

  # Identifies the answers that were last sent successfully.
  def submitted_digest=(digest)
    write_metadata(submitted_digest: digest)
  end

  def submitted_digest
    metadata[:submitted_digest]
  end

  private

  def acquire_submission_lock
    give_up_at = monotonic_now + WAIT
    until rails_store.write(submission_lock_key, true, unless_exist: true, expires_in: EXPIRY)
      return false if monotonic_now >= give_up_at

      sleep 0.1
    end
    true
  end

  def monotonic_now
    Process.clock_gettime(Process::CLOCK_MONOTONIC)
  end

  def submission_lock_key
    "submission_lock-#{@session.id}-#{@app_id}"
  end
end
