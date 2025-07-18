module Api
  module V1
      class ChallengesController < ApplicationController
        # before_action :set_challenge, only: [ :show, :update, :destroy ]
        # GET/api/v1/challenges
        def index
          @challenges = Challenge.all
          render json: {
            data: @challenges },
            status: :ok
        end

        # POST /api/v1/challenges
        # create single challenge
        # initialize challenge with params
        # save challenge
        # render created challenge
        # handle errors if any
        def create
         @challenge = Challenge.new(challenge_params)
          if @challenge.save
            render json: {
              message: "Challenge created successfully",
              data: @challenge
            }, status: :created
          else
            render json: {
              message: "Failed to create challenge",
              errors: @challenge.errors.full_messages
            }, status: :unprocessable_entity
          end
        end

        # GET /api/v1/challenges/:id
        def show
          # show single challenge
          # find challenge by id
          # render challenge
          # handle not found error
          @challenge = Challenge.find_by(id: params[:id])
          if @challenge
            render json: {
              message: "Challenge found",
              data: @challenge
            }, status: :ok
          else
            render json: {
              message: "Challenge not found"
            }, status: :not_found
          end
        end

        # PUT/PATCH /api/v1/challenges/:id
        def update
          # update single challenge
          # find challenge by id
          # update attributes
          # save changes
          # render updated challenge
          # handle not found error
          @challenge = Challenge.find_by(id: params[:id])
          if @challenge
            if @challenge.update(challenge_params)
              render json: {
                message: "Challenge updated !",
                data: @challenge
              }, status: :ok
            else
              render json: {
                message: "Failed to update !",
                errors: @challenge.errors.full_messages
              }, status: :unprocessable_entity
            end
          else
            render json: {
              message: "Challenge not found"
            }, status: :not_found
          end
        end

        # DELETE /api/v1/challenges/:id
        def destroy
          # delete signle challenge
          # find challenge by id
          # destroy challenge
          # render success message
          # handle not found error
          @challenge = Challenge.find_by(id: params[:id])
          if @challenge
            @challenge.destroy
            render json: {
              message: "Challenge deleted successfully"
            }, status: :ok
          else
            render json: {
              message: "Challenge not found"
            }, status: :not_found
          end

        end


        private

        def challenge_params
            params.require(:challenge).permit(:title, :description, :start_date, :end_date)
        end
      end
  end
end
